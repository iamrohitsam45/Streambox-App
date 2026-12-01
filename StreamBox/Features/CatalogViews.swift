import SwiftUI

struct HomeView: View {
    @Environment(DemoStore.self) private var store
    private var catalog:[StreamContent] { StreamContent.catalog.filter { !store.selectedProfile!.isKids || $0.rating == "U" } }
    var body: some View { NavigationStack { ScrollView { VStack(alignment:.leading,spacing:24) { HStack { VStack(alignment:.leading) { Text("STREAMBOX").font(.caption.weight(.bold)).tracking(2).foregroundStyle(Color.cyanAccent); Text("Good evening, \(store.selectedProfile?.name ?? "there")").font(.title.bold()) }; Spacer(); DemoBadge() }
            NavigationLink(value:catalog[0]) { FeaturedCard(item:catalog[0]) }.buttonStyle(.plain)
            Rail(title:"Trending Now",items:Array(catalog.prefix(8)))
            if !continueWatching.isEmpty { Rail(title:"Continue Watching",items:continueWatching,progresses:true) }
            Rail(title:"Because you like \(store.selectedProfile?.genres.first ?? "great stories")",items:recommendations)
            Rail(title:"Recently Added",items:Array(catalog.reversed()))
        }.padding(.vertical) }.background(Color.midnight).navigationDestination(for:StreamContent.self) { DetailsView(item:$0) } } }
    private var continueWatching:[StreamContent] { catalog.filter { (store.progress[$0.id]?.fraction ?? 0) > 0 && (store.progress[$0.id]?.fraction ?? 0) < 0.95 } }
    private var recommendations:[StreamContent] { catalog.sorted { score($0) > score($1) } }
    private func score(_ content:StreamContent) -> Int { let match = Set(content.genres).intersection(store.selectedProfile?.genres ?? []).count; return match * 20 + (content.year - 2020) }
}
struct FeaturedCard: View { let item:StreamContent; var body: some View { ZStack(alignment:.bottomLeading) { LinearGradient(colors:[Color(item.tint),.midnight],startPoint:.topLeading,endPoint:.bottomTrailing).frame(height:370); Image(systemName:item.symbol).font(.system(size:100)).frame(maxWidth:.infinity,maxHeight:.infinity).foregroundStyle(.white.opacity(0.7)); VStack(alignment:.leading,spacing:10) { Text(item.title).font(.system(size:32,weight:.black)); Text(item.synopsis).lineLimit(2).foregroundStyle(.white.opacity(0.8)); Label("Play demo",systemImage:"play.fill").font(.headline).padding(.horizontal,18).padding(.vertical,10).background(.white,in:Capsule()).foregroundStyle(.black) }.padding(22) }.clipShape(RoundedRectangle(cornerRadius:24,style:.continuous)) } }
struct Rail: View { let title:String; let items:[StreamContent]; var progresses = false; @Environment(DemoStore.self) private var store; var body:some View { VStack(alignment:.leading,spacing:10) { Text(title).font(.title3.bold()).padding(.horizontal); ScrollView(.horizontal,showsIndicators:false) { LazyHStack(spacing:12) { ForEach(items) { item in NavigationLink(value:item) { Poster(item:item,progress:progresses ? store.progress[item.id]?.fraction : nil) }.buttonStyle(.plain) } }.padding(.horizontal) } } } }

struct SearchView: View { @Environment(DemoStore.self) private var store; @State private var query=""; var result:[StreamContent] { let terms=query.lowercased(); return StreamContent.catalog.filter { terms.isEmpty || $0.title.lowercased().contains(terms) || $0.genres.joined().lowercased().contains(terms) || $0.language.lowercased().contains(terms) } }; var body:some View { NavigationStack { ScrollView { LazyVGrid(columns:[GridItem(.adaptive(minimum:142),spacing:16)],spacing:16) { ForEach(result) { item in NavigationLink(value:item) { Poster(item:item) }.buttonStyle(.plain) } }.padding() }.background(Color.midnight).navigationTitle("Search").searchable(text:$query,prompt:"Titles, genres, languages").navigationDestination(for:StreamContent.self) { DetailsView(item:$0) } } } }

struct LibraryView: View { @Environment(DemoStore.self) private var store; var body:some View { NavigationStack { Group { let items=StreamContent.catalog.filter{store.watchlist.contains($0.id)}; if items.isEmpty { ContentUnavailableView("Your list is waiting",systemImage:"bookmark",description:Text("Save stories to watch later.")) } else { List(items) { item in NavigationLink(value:item) { HStack { Poster(item:item).scaleEffect(0.55,anchor:.leading).frame(width:82,height:112); Text(item.title).font(.headline) } } }.scrollContentBackground(.hidden) } }.background(Color.midnight).navigationTitle("My List").navigationDestination(for:StreamContent.self) { DetailsView(item:$0) } } } }

struct DownloadsView: View { @Environment(DemoStore.self) private var store
    var body: some View { NavigationStack { List { if store.downloads.isEmpty { ContentUnavailableView("No downloads", systemImage:"arrow.down.circle", description:Text("Download eligible titles for the demo.")) } else { ForEach(store.downloads) { d in VStack(alignment:.leading,spacing:8) { HStack { Image(systemName:d.state == .completed ? "checkmark.circle.fill" : "arrow.down.circle.fill").foregroundStyle(d.state == .completed ? .green : .cyanAccent); Text(d.title); Spacer(); Text(d.state.rawValue.capitalized).font(.caption).foregroundStyle(.secondary) }; ProgressView(value:d.progress) } } } }.scrollContentBackground(.hidden).background(Color.midnight).navigationTitle("Downloads").toolbar { ToolbarItem(placement:.topBarTrailing) { DemoBadge() } } } } }

struct AccountView: View { @Environment(DemoStore.self) private var store
    var body: some View { NavigationStack { List {
        Section { HStack { Image(systemName:store.selectedProfile?.avatar ?? "person.fill").font(.largeTitle).foregroundStyle(Color.violet); VStack(alignment:.leading) { Text(store.selectedProfile?.name ?? "Viewer").font(.headline); Text(store.isPremium ? "Premium demo" : "Free demo").foregroundStyle(.secondary) } }; Button("Switch profile") { store.selectedProfileID=nil } }
        Section("Membership") { Button(store.isPremium ? "Premium active" : "Unlock Premium Demo") { store.isPremium=true }.foregroundStyle(Color.cyanAccent); Text("Fictional local entitlement only — no payment is processed.").font(.caption).foregroundStyle(.secondary) }
        Section("Developer") { Toggle("Simulate offline",isOn: Bindable(store).simulateOffline); Toggle("Playback failure",isOn: Bindable(store).simulatePlaybackFailure); Button("Open Developer Panel") { store.showDeveloper=true }; Button("Reset demo data",role:.destructive) { UserDefaults.standard.removePersistentDomain(forName:Bundle.main.bundleIdentifier!); store.selectedProfileID=nil } }
    }.scrollContentBackground(.hidden).background(Color.midnight).navigationTitle("Profile") } }
}
