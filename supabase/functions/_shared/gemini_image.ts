// Imagen con Nano Banana (modelos de imagen de Gemini): devuelve los bytes de
// la primera imagen que salga, o null si ningún modelo la da.

// Modelos de Gemini que devuelven imágenes con generateContent (los nombres
// cambian con el tiempo, así que se piden a Google). Flash primero.
async function imageModels(apiKey: string): Promise<string[]> {
  const res = await fetch(
    `https://generativelanguage.googleapis.com/v1beta/models?key=${apiKey}`,
  );
  if (!res.ok) return [];
  const data = await res.json();
  return (data?.models ?? [])
    .filter((m: any) =>
      String(m?.name ?? "").includes("image") &&
      m?.supportedGenerationMethods?.includes("generateContent")
    )
    .map((m: any) => m.name as string)
    .sort((a: string, b: string) =>
      Number(!a.includes("flash")) - Number(!b.includes("flash")) ||
      b.localeCompare(a)
    );
}

// aspectRatio ("4:3"...) lo entienden los modelos de imagen actuales; si uno
// lo rechaza, se le vuelve a pedir sin él. preferModel ("gemini-2.5-flash-image")
// se prueba primero, p. ej. para controlar el precio por imagen; si ya no
// existe, se sigue con los demás.
// Cliente HTTP propio (Deno), sin reutilizar conexiones; undefined donde no
// existe y se usa el de siempre.
function freshClient(): { close(): void } | undefined {
  // deno-lint-ignore no-explicit-any
  const create = (Deno as any).createHttpClient;
  if (typeof create !== "function") return undefined;
  try {
    return create({ http2: false, poolMaxIdlePerHost: 0 });
  } catch (_) {
    return undefined;
  }
}

export async function geminiImage(
  apiKey: string,
  prompt: string,
  aspectRatio?: string,
  preferModel?: string,
): Promise<Uint8Array | null> {
  const first = preferModel
    ? (preferModel.startsWith("models/") ? preferModel : `models/${preferModel}`)
    : null;
  const others = (await imageModels(apiKey)).filter((m) => m !== first);
  for (const model of first ? [first, ...others] : others) {
    const call = async (withRatio: boolean) => {
      // Conexión nueva para cada imagen. Reutilizando la de la anterior, la
      // respuesta (1–2 MB) se cortaba a medias en el script de pre-generación
      // ("error reading a body from connection") cuando Google ya la había
      // hecho y cobrado.
      const client = freshClient();
      try {
        for (let attempt = 0;; attempt++) {
          let res: Response;
          try {
            res = await fetch(
              `https://generativelanguage.googleapis.com/v1beta/${model}:generateContent?key=${apiKey}`,
              {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({
                  contents: [{ parts: [{ text: prompt }] }],
                  generationConfig: {
                    responseModalities: ["TEXT", "IMAGE"],
                    ...(withRatio ? { imageConfig: { aspectRatio } } : {}),
                  },
                }),
                ...(client ? { client } : {}),
              } as RequestInit,
            );
          } catch (e) {
            // Sin respuesta, Google no ha hecho la imagen: se puede repetir.
            if (attempt >= 1 || !(e instanceof TypeError)) throw e;
            console.error(`${model}: ${e.message}; reintento`);
            continue;
          }
          // Con respuesta la imagen ya está cobrada: si se corta al leerla,
          // no se repite (se pagaría dos veces).
          try {
            return { status: res.status, ok: res.ok, text: await res.text() };
          } catch (e) {
            console.error(`${model}: respuesta cortada, sin reintento: ${e}`);
            return { status: 0, ok: false, text: "" };
          }
        }
      } finally {
        client?.close();
      }
    };
    let res = await call(!!aspectRatio);
    if (res.status === 400 && aspectRatio) res = await call(false);
    // Cortada al leer: ya cobrada, no se prueba con otro modelo.
    if (res.status === 0) return null;
    if (!res.ok) {
      console.error(`${model}: HTTP ${res.status} ${res.text}`);
      // Sin saldo o tope de gasto del mes: los demás modelos darán lo mismo.
      if (res.status === 402 || res.status === 429) return null;
      continue;
    }
    const data = JSON.parse(res.text);
    const part = (data?.candidates?.[0]?.content?.parts ?? []).find(
      (p: any) => p?.inlineData?.data,
    );
    if (!part) continue;
    return Uint8Array.from(atob(part.inlineData.data), (c) => c.charCodeAt(0));
  }
  return null;
}
