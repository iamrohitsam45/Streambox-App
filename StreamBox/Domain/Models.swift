import Foundation

enum ContentKind: String, Codable, CaseIterable { case movie, series, documentary }
enum Tier: String, Codable { case free, standard, premium }

struct StreamContent: Identifiable, Hashable, Codable {
    let id: String
    let title: String
    let synopsis: String
    let kind: ContentKind
    let year: Int
    let runtime: Int
    let rating: String
    let genres: [String]
    let language: String
    let tier: Tier
    let symbol: String
    let tint: String
    let isDownloadable: Bool
    var episodes: [Episode] = []
    var playbackURL: URL { URL(string: "https://devstreaming-cdn.apple.com/videos/streaming/examples/img_bipbop_adv_example_ts/master.m3u8")! }
}
struct Episode: Identifiable, Hashable, Codable { let id: String; let title: String; let summary: String; let runtime: Int }
struct Profile: Identifiable, Hashable, Codable { let id: String; var name: String; var avatar: String; var isKids: Bool; var genres: [String] }
struct PlaybackProgress: Codable, Hashable { var seconds: Double; var duration: Double; var updatedAt: Date; var fraction: Double { duration == 0 ? 0 : seconds / duration } }
enum DownloadState: String, Codable { case queued, downloading, completed, failed }
struct DownloadItem: Identifiable, Codable, Hashable { let id: String; let contentID: String; var title: String; var progress: Double; var state: DownloadState }

extension StreamContent {
    static let catalog: [StreamContent] = [
        .init(id:"neon-horizon",title:"Neon Horizon",synopsis:"A signal technician finds a city hiding in the aurora.",kind:.movie,year:2026,runtime:112,rating:"13+",genres:["Sci‑Fi","Thriller"],language:"English",tier:.free,symbol:"sparkles",tint:"purple",isDownloadable:true),
        .init(id:"last-archive",title:"The Last Archive",synopsis:"Memory curators race to preserve a vanished civilization.",kind:.series,year:2026,runtime:48,rating:"16+",genres:["Mystery","Drama"],language:"English",tier:.standard,symbol:"books.vertical.fill",tint:"indigo",isDownloadable:true,episodes:[.init(id:"la-1",title:"S1 E1 · The Signal",summary:"The archive wakes.",runtime:48),.init(id:"la-2",title:"S1 E2 · Pale Blue",summary:"A missing record surfaces.",runtime:51)]),
        .init(id:"velvet-tide",title:"Velvet Tide",synopsis:"One summer changes the rhythm of a coastal town.",kind:.movie,year:2025,runtime:104,rating:"13+",genres:["Drama","Romance"],language:"French",tier:.free,symbol:"water.waves",tint:"pink",isDownloadable:true),
        .init(id:"wild-orbit",title:"Wild Orbit",synopsis:"A breathtaking survey of life adapting beyond Earth.",kind:.documentary,year:2026,runtime:72,rating:"U",genres:["Documentary","Family"],language:"English",tier:.premium,symbol:"globe.americas.fill",tint:"cyan",isDownloadable:true),
        .init(id:"paper-cities",title:"Paper Cities",synopsis:"An architect follows maps that redraw themselves at midnight.",kind:.series,year:2024,runtime:44,rating:"13+",genres:["Mystery","Drama"],language:"Hindi",tier:.standard,symbol:"map.fill",tint:"orange",isDownloadable:true),
        .init(id:"bright-side",title:"The Bright Side",synopsis:"A found family opens an unusual late-night café.",kind:.movie,year:2025,runtime:96,rating:"U",genres:["Comedy","Family"],language:"English",tier:.free,symbol:"cup.and.saucer.fill",tint:"yellow",isDownloadable:false),
        .init(id:"iron-garden",title:"Iron Garden",synopsis:"A botanist discovers sentient machinery below the greenhouse.",kind:.movie,year:2026,runtime:121,rating:"16+",genres:["Action","Sci‑Fi"],language:"Tamil",tier:.premium,symbol:"gearshape.2.fill",tint:"red",isDownloadable:true),
        .init(id:"small-wonders",title:"Small Wonders",synopsis:"Everyday inventions with extraordinary consequences.",kind:.documentary,year:2025,runtime:64,rating:"U",genres:["Documentary","Kids"],language:"English",tier:.free,symbol:"lightbulb.max.fill",tint:"mint",isDownloadable:true),
        .init(id:"seventh-dawn",title:"Seventh Dawn",synopsis:"Seven strangers enter a wilderness with one shared secret.",kind:.series,year:2026,runtime:52,rating:"16+",genres:["Thriller","Action"],language:"English",tier:.premium,symbol:"sunrise.fill",tint:"teal",isDownloadable:true),
        .init(id:"monsoon-notes",title:"Monsoon Notes",synopsis:"Two composers chase a melody across a rain-soaked country.",kind:.movie,year:2024,runtime:109,rating:"13+",genres:["Drama","Romance"],language:"Hindi",tier:.standard,symbol:"cloud.rain.fill",tint:"blue",isDownloadable:true),
        .init(id:"quiet-code",title:"Quiet Code",synopsis:"A reclusive engineer detects a pattern in every city camera.",kind:.series,year:2025,runtime:46,rating:"16+",genres:["Thriller","Sci‑Fi"],language:"English",tier:.standard,symbol:"chevron.left.forwardslash.chevron.right",tint:"green",isDownloadable:true),
        .init(id:"moon-kites",title:"Moon Kites",synopsis:"A young inventor builds a flying festival for her neighborhood.",kind:.movie,year:2026,runtime:82,rating:"U",genres:["Kids","Family"],language:"English",tier:.free,symbol:"kite",tint:"purple",isDownloadable:true)
    ]
}
