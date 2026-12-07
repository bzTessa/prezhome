import SwiftUI
import WidgetKit

// Widgets de PrezHome en la pantalla de inicio del iPhone: Hoy, Compra,
// Semana de la casa y Apuntar. Son los mismos que en Android
// (android/.../TodayWidgetProvider.kt y HomeWidgets.kt), con los mismos
// dibujos. La app guarda los textos ya traducidos en el App Group
// (services/home_screen_widget.dart) y pide repintarlos; aquí solo se leen.
// Al tocarlos se abre la app con prezhome://<pantalla>?homeWidget, que
// main_shell.dart recibe con HomeWidget.widgetClicked.

let appGroup = "group.com.prezhome.app"

private func store() -> UserDefaults? { UserDefaults(suiteName: appGroup) }

private func text(_ key: String) -> String? {
  guard let v = store()?.string(forKey: key), !v.isEmpty else { return nil }
  return v
}

private func link(_ screen: String) -> URL {
  URL(string: "prezhome://\(screen)?homeWidget")!
}

// MARK: - Datos

struct TodayEntry: TimelineEntry {
  let date: Date
  let day: String
  let mealTag: String?
  let meal: String?
  let line1: String?
  let line2: String?
}

struct ShoppingEntry: TimelineEntry {
  let date: Date
  let title: String
  let count: String
  let items: String?
}

struct WeekEntry: TimelineEntry {
  let date: Date
  let title: String
  let count: String
  let days: [Bool]
  let today: Int
  let letters: [String]
}

struct CaptureEntry: TimelineEntry {
  let date: Date
  let add: String
  let scan: String
}

// Los datos cambian cuando la app los guarda y llama a reloadTimelines, así
// que basta con una entrada y la política .never.
struct TodayProvider: TimelineProvider {
  func placeholder(in context: Context) -> TodayEntry {
    TodayEntry(date: Date(), day: "PREZHOME", mealTag: nil, meal: nil, line1: nil, line2: nil)
  }
  func getSnapshot(in context: Context, completion: @escaping (TodayEntry) -> Void) {
    completion(read())
  }
  func getTimeline(in context: Context, completion: @escaping (Timeline<TodayEntry>) -> Void) {
    completion(Timeline(entries: [read()], policy: .never))
  }
  private func read() -> TodayEntry {
    TodayEntry(
      date: Date(), day: text("w_date") ?? "PrezHome", mealTag: text("w_meal_tag"),
      meal: text("w_meal"), line1: text("w_line1"), line2: text("w_line2"))
  }
}

struct ShoppingProvider: TimelineProvider {
  func placeholder(in context: Context) -> ShoppingEntry {
    ShoppingEntry(date: Date(), title: "PrezHome", count: "", items: nil)
  }
  func getSnapshot(in context: Context, completion: @escaping (ShoppingEntry) -> Void) {
    completion(read())
  }
  func getTimeline(in context: Context, completion: @escaping (Timeline<ShoppingEntry>) -> Void) {
    completion(Timeline(entries: [read()], policy: .never))
  }
  private func read() -> ShoppingEntry {
    ShoppingEntry(
      date: Date(), title: text("ws_title") ?? "PrezHome", count: text("ws_count") ?? "",
      items: text("ws_items"))
  }
}

struct WeekProvider: TimelineProvider {
  func placeholder(in context: Context) -> WeekEntry { read() }
  func getSnapshot(in context: Context, completion: @escaping (WeekEntry) -> Void) {
    completion(read())
  }
  func getTimeline(in context: Context, completion: @escaping (Timeline<WeekEntry>) -> Void) {
    completion(Timeline(entries: [read()], policy: .never))
  }
  private func read() -> WeekEntry {
    // "1101000": un carácter por día, de lunes a domingo.
    let days = Array(text("ww_days") ?? "0000000").map { $0 == "1" }
    let letters = Array(text("ww_letters") ?? "LMXJVSD").map(String.init)
    let today = store()?.object(forKey: "ww_today") as? Int ?? -1
    return WeekEntry(
      date: Date(), title: text("ww_title") ?? "PrezHome", count: text("ww_count") ?? "",
      days: (0..<7).map { $0 < days.count && days[$0] },
      today: today,
      letters: (0..<7).map { $0 < letters.count ? letters[$0] : "" })
  }
}

struct CaptureProvider: TimelineProvider {
  func placeholder(in context: Context) -> CaptureEntry { read() }
  func getSnapshot(in context: Context, completion: @escaping (CaptureEntry) -> Void) {
    completion(read())
  }
  func getTimeline(in context: Context, completion: @escaping (Timeline<CaptureEntry>) -> Void) {
    completion(Timeline(entries: [read()], policy: .never))
  }
  private func read() -> CaptureEntry {
    CaptureEntry(
      date: Date(), add: text("wc_add") ?? "+",
      scan: text("wc_scan") ?? NSLocalizedString("capture_scan", comment: ""))
  }
}

// MARK: - Aspecto

private extension Color {
  static let widBg = Color("WidBg")
  static let widInk = Color("WidInk")
  static let widMuted = Color("WidMuted")
  static let widAccent = Color("WidAccent")
  static let widDone = Color("WidDone")
  static let widEmpty = Color("WidEmpty")
  static let widButton = Color("WidButton")
  static let widOnButton = Color("WidOnButton")
}

private struct Drawing: View {
  let name: String
  let size: CGFloat
  var body: some View {
    Image(name).resizable().scaledToFit().frame(width: size, height: size)
      .accessibilityHidden(true)
  }
}

// Papel crema (o tostado en oscuro). En iOS 17 el sistema pone el margen;
// antes lo ponemos nosotros.
private struct Paper: ViewModifier {
  @ViewBuilder
  func body(content: Content) -> some View {
    if #available(iOSApplicationExtension 17.0, *) {
      content.containerBackground(Color.widBg, for: .widget)
    } else {
      content.padding(16).frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.widBg)
    }
  }
}

private extension View {
  func paper() -> some View { modifier(Paper()) }
}

// MARK: - Hoy

struct TodayView: View {
  let entry: TodayEntry
  @Environment(\.widgetFamily) var family

  var body: some View {
    HStack(alignment: .bottom, spacing: 8) {
      VStack(alignment: .leading, spacing: 0) {
        Text(entry.day).font(.system(size: 11, weight: .bold)).kerning(0.6)
          .foregroundColor(.widAccent).lineLimit(1)
        if let tag = entry.mealTag {
          Text(tag).font(.system(size: 12)).foregroundColor(.widMuted).lineLimit(1)
            .padding(.top, 8)
        }
        Text(entry.meal ?? NSLocalizedString("today_empty", comment: ""))
          .font(.system(size: family == .systemSmall ? 16 : 19, design: .serif))
          .foregroundColor(.widInk).lineLimit(2).padding(.top, 2)
        if let l = entry.line1 {
          Text(l).font(.system(size: 13)).foregroundColor(.widInk).lineLimit(1).padding(.top, 8)
        }
        if let l = entry.line2, family != .systemSmall {
          Text(l).font(.system(size: 13)).foregroundColor(.widInk).lineLimit(1).padding(.top, 2)
        }
        Spacer(minLength: 0)
      }
      .frame(maxWidth: .infinity, alignment: .leading)
      if family != .systemSmall {
        Drawing(name: "wid_comida", size: 72)
      }
    }
    .paper()
    .widgetURL(link("hoy"))
  }
}

struct TodayWidget: Widget {
  var body: some WidgetConfiguration {
    StaticConfiguration(kind: "TodayWidget", provider: TodayProvider()) {
      TodayView(entry: $0)
    }
    .configurationDisplayName("PrezHome · " + NSLocalizedString("today_name", comment: ""))
    .description(NSLocalizedString("today_description", comment: ""))
    .supportedFamilies([.systemSmall, .systemMedium])
  }
}

// MARK: - Compra

struct ShoppingView: View {
  let entry: ShoppingEntry
  @Environment(\.widgetFamily) var family

  var body: some View {
    HStack(alignment: .bottom, spacing: 8) {
      VStack(alignment: .leading, spacing: 0) {
        Text(entry.title).font(.system(size: family == .systemSmall ? 16 : 19, design: .serif))
          .foregroundColor(.widInk).lineLimit(1)
        if !entry.count.isEmpty {
          Text(entry.count).font(.system(size: 13, weight: .bold)).foregroundColor(.widAccent)
            .lineLimit(1).padding(.top, 2)
        }
        Text(entry.items ?? NSLocalizedString("shopping_empty", comment: ""))
          .font(.system(size: 13)).foregroundColor(.widInk)
          .lineLimit(family == .systemSmall ? 3 : 4).padding(.top, 6)
        Spacer(minLength: 0)
      }
      .frame(maxWidth: .infinity, alignment: .leading)
      if family != .systemSmall {
        Drawing(name: "wid_compra", size: 64)
      }
    }
    .paper()
    .widgetURL(link("compra"))
  }
}

struct ShoppingWidget: Widget {
  var body: some WidgetConfiguration {
    StaticConfiguration(kind: "ShoppingWidget", provider: ShoppingProvider()) {
      ShoppingView(entry: $0)
    }
    .configurationDisplayName("PrezHome · " + NSLocalizedString("shopping_name", comment: ""))
    .description(NSLocalizedString("shopping_description", comment: ""))
    .supportedFamilies([.systemSmall, .systemMedium])
  }
}

// MARK: - Semana de la casa

struct WeekView: View {
  let entry: WeekEntry

  var body: some View {
    VStack(alignment: .leading, spacing: 10) {
      HStack(spacing: 8) {
        Drawing(name: "wid_semana", size: 40)
        VStack(alignment: .leading, spacing: 0) {
          Text(entry.title).font(.system(size: 14, weight: .bold)).foregroundColor(.widInk)
            .lineLimit(1)
          if !entry.count.isEmpty {
            Text(entry.count).font(.system(size: 12, weight: .bold)).foregroundColor(.widDone)
              .lineLimit(1)
          }
        }
      }
      HStack(spacing: 2) {
        ForEach(0..<7, id: \.self) { i in
          Text(entry.letters[i])
            .font(.system(size: 10, weight: .bold))
            .foregroundColor(entry.days[i] ? .widOnButton : .widMuted)
            .frame(width: 18, height: 18)
            .background(Circle().fill(entry.days[i] ? Color.widDone : Color.widEmpty))
            .overlay(Circle().stroke(Color.widInk, lineWidth: i == entry.today ? 2 : 0))
            .frame(maxWidth: .infinity)
        }
      }
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    .paper()
    .widgetURL(link("semana"))
  }
}

struct WeekWidget: Widget {
  var body: some WidgetConfiguration {
    StaticConfiguration(kind: "WeekWidget", provider: WeekProvider()) {
      WeekView(entry: $0)
    }
    .configurationDisplayName("PrezHome · " + NSLocalizedString("week_name", comment: ""))
    .description(NSLocalizedString("week_description", comment: ""))
    .supportedFamilies([.systemSmall, .systemMedium])
  }
}

// MARK: - Apuntar

struct CaptureView: View {
  let entry: CaptureEntry
  @Environment(\.widgetFamily) var family

  private var addButton: some View {
    Text(entry.add).font(.system(size: 13, weight: .bold)).foregroundColor(.widOnButton)
      .lineLimit(1).frame(maxWidth: .infinity, minHeight: 36)
      .background(Capsule().fill(Color.widButton))
  }

  var body: some View {
    Group {
      if family == .systemSmall {
        // En el pequeño iOS no deja dos botones: todo abre "Apuntar".
        VStack(spacing: 8) {
          Drawing(name: "wid_apuntar", size: 64)
          addButton
        }
        .widgetURL(link("apuntar"))
      } else {
        HStack(spacing: 12) {
          Drawing(name: "wid_apuntar", size: 72)
          VStack(spacing: 6) {
            Link(destination: link("apuntar")) { addButton }
            Link(destination: link("ticket")) {
              Text(entry.scan).font(.system(size: 13, weight: .bold)).foregroundColor(.widInk)
                .lineLimit(1).frame(maxWidth: .infinity, minHeight: 32)
            }
          }
        }
      }
    }
    .paper()
  }
}

struct CaptureWidget: Widget {
  var body: some WidgetConfiguration {
    StaticConfiguration(kind: "CaptureWidget", provider: CaptureProvider()) {
      CaptureView(entry: $0)
    }
    .configurationDisplayName("PrezHome · " + NSLocalizedString("capture_name", comment: ""))
    .description(NSLocalizedString("capture_description", comment: ""))
    .supportedFamilies([.systemSmall, .systemMedium])
  }
}

@main
struct PrezHomeWidgets: WidgetBundle {
  var body: some Widget {
    TodayWidget()
    ShoppingWidget()
    WeekWidget()
    CaptureWidget()
  }
}
