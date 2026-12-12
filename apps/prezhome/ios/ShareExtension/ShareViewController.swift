import UIKit

// "Compartir → PrezHome" en iOS (Instagram, TikTok, YouTube, Safari...).
// Con el App Group group.com.prezhome.app activo, guarda el enlace sin salir
// de la app desde la que se comparte (tarjeta "Guardada en PrezHome") y
// AppDelegate.swift se lo da a Flutter al abrir PrezHome (canal prezhome/share,
// método "pending"). Sin App Group, abre PrezHome con
// com.prezhome.app://share?text=..., que services/share_inbox.dart recibe.
class ShareViewController: UIViewController {
  static let appGroup = "group.com.prezhome.app"
  static let pendingKey = "share.pending"

  private var text: String?

  override func viewDidLoad() {
    super.viewDidLoad()
    view.backgroundColor = UIColor.black.withAlphaComponent(0.25)
  }

  override func viewDidAppear(_ animated: Bool) {
    super.viewDidAppear(animated)
    sharedText { text in
      DispatchQueue.main.async {
        guard let text = text, !text.isEmpty else { return self.done() }
        self.text = text
        if Self.savePending(text) {
          self.showSavedCard()
        } else {
          self.openNow()
        }
      }
    }
  }

  // El enlace si lo hay (Instagram y TikTok mandan la URL); si no, el texto.
  private func sharedText(_ done: @escaping (String?) -> Void) {
    let providers = (extensionContext?.inputItems as? [NSExtensionItem] ?? [])
      .flatMap { $0.attachments ?? [] }
    if let p = providers.first(where: { $0.hasItemConformingToTypeIdentifier("public.url") }) {
      p.loadItem(forTypeIdentifier: "public.url") { item, _ in done((item as? URL)?.absoluteString) }
    } else if let p = providers.first(where: { $0.hasItemConformingToTypeIdentifier("public.plain-text") }) {
      p.loadItem(forTypeIdentifier: "public.plain-text") { item, _ in done(item as? String) }
    } else {
      done(nil)
    }
  }

  // false si el App Group no está activo (falta el paso en Xcode/Apple).
  static func savePending(_ text: String) -> Bool {
    guard FileManager.default.containerURL(
      forSecurityApplicationGroupIdentifier: appGroup) != nil,
      let defaults = UserDefaults(suiteName: appGroup)
    else { return false }
    var list = defaults.stringArray(forKey: pendingKey) ?? []
    list.append(text)
    defaults.set(list, forKey: pendingKey)
    return true
  }

  private static func removePending(_ text: String) {
    guard let defaults = UserDefaults(suiteName: appGroup) else { return }
    var list = defaults.stringArray(forKey: pendingKey) ?? []
    if let i = list.lastIndex(of: text) { list.remove(at: i) }
    defaults.set(list, forKey: pendingKey)
  }

  private var spanish: Bool {
    (Locale.preferredLanguages.first ?? "es").hasPrefix("es")
  }

  private func showSavedCard() {
    let card = UIView()
    card.backgroundColor = UIColor(red: 0.99, green: 0.97, blue: 0.93, alpha: 1)
    card.layer.cornerRadius = 24
    card.translatesAutoresizingMaskIntoConstraints = false

    let title = UILabel()
    title.text = spanish ? "Guardada en PrezHome" : "Saved to PrezHome"
    title.font = .systemFont(ofSize: 19, weight: .semibold)
    title.textColor = UIColor(red: 0.18, green: 0.15, blue: 0.13, alpha: 1)

    let body = UILabel()
    body.text = spanish
      ? "Te la preparo cuando abras la app. Puedes seguir viendo vídeos."
      : "It will be ready when you open the app. Keep watching."
    body.font = .systemFont(ofSize: 15)
    body.textColor = UIColor(red: 0.38, green: 0.34, blue: 0.31, alpha: 1)
    body.numberOfLines = 0

    let ok = UIButton(type: .system)
    ok.setTitle(spanish ? "Seguir aquí" : "Stay here", for: .normal)
    ok.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
    ok.backgroundColor = UIColor(red: 0.74, green: 0.38, blue: 0.27, alpha: 1)
    ok.setTitleColor(.white, for: .normal)
    ok.layer.cornerRadius = 22
    ok.heightAnchor.constraint(equalToConstant: 44).isActive = true
    ok.addTarget(self, action: #selector(done), for: .touchUpInside)

    let open = UIButton(type: .system)
    open.setTitle(spanish ? "Importarla ahora" : "Import it now", for: .normal)
    open.titleLabel?.font = .systemFont(ofSize: 16)
    open.setTitleColor(UIColor(red: 0.62, green: 0.29, blue: 0.19, alpha: 1), for: .normal)
    open.heightAnchor.constraint(equalToConstant: 44).isActive = true
    open.addTarget(self, action: #selector(openNowTapped), for: .touchUpInside)

    let stack = UIStackView(arrangedSubviews: [title, body, ok, open])
    stack.axis = .vertical
    stack.spacing = 10
    stack.setCustomSpacing(18, after: body)
    stack.translatesAutoresizingMaskIntoConstraints = false
    card.addSubview(stack)
    view.addSubview(card)
    NSLayoutConstraint.activate([
      card.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
      card.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
      card.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -12),
      stack.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 20),
      stack.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -20),
      stack.topAnchor.constraint(equalTo: card.topAnchor, constant: 20),
      stack.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -12),
    ])
    UINotificationFeedbackGenerator().notificationOccurred(.success)
  }

  @objc private func openNowTapped() {
    if let text = text { Self.removePending(text) }
    openNow()
  }

  private func openNow() {
    if let text = text, let url = Self.appUrl(text) { openApp(url) }
    done()
  }

  @objc private func done() {
    extensionContext?.completeRequest(returningItems: nil)
  }

  static func appUrl(_ text: String) -> URL? {
    let allowed = CharacterSet.alphanumerics.union(CharacterSet(charactersIn: "-._~"))
    guard let q = text.addingPercentEncoding(withAllowedCharacters: allowed) else { return nil }
    return URL(string: "com.prezhome.app://share?text=\(q)")
  }

  // Las extensiones no pueden llamar a UIApplication.open: se busca la
  // UIApplication en la cadena de respondedores y se llama al método por su
  // nombre (lo mismo que hacen otras apps de recetas con su "Compartir").
  private func openApp(_ url: URL) {
    typealias Open = @convention(c) (
      AnyObject, Selector, NSURL, NSDictionary, (@convention(block) (Bool) -> Void)?
    ) -> Void
    let sel = NSSelectorFromString("openURL:options:completionHandler:")
    var responder: UIResponder? = self
    while let r = responder {
      if let app = r as? UIApplication, app.responds(to: sel) {
        let open = unsafeBitCast(app.method(for: sel), to: Open.self)
        open(app, sel, url as NSURL, NSDictionary(), nil)
        return
      }
      responder = r.next
    }
  }
}
