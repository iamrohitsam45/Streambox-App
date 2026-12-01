import SwiftUI

@main struct StreamBoxApp: App {
    @State private var store = DemoStore()
    var body: some Scene { WindowGroup { RootView().environment(store).preferredColorScheme(.dark) } }
}

struct RootView: View {
    @Environment(DemoStore.self) private var store
    var body: some View { Group { if store.selectedProfileID == nil { ProfilePicker() } else { MainTabs() } }.tint(.violet).background(Color.midnight).sheet(isPresented: Bindable(store).showDeveloper) { DeveloperPanel() } }
}

struct ProfilePicker: View {
    @Environment(DemoStore.self) private var store
    var body: some View { VStack(spacing:24) { Spacer(); Image(systemName:"play.rectangle.fill").font(.system(size:64)).foregroundStyle(Color.violet); Text("StreamBox").font(.largeTitle.bold()); Text("Who’s watching?").font(.title3).foregroundStyle(.secondary); HStack(spacing:20) { ForEach(store.profiles) { profile in Button { store.selectedProfileID = profile.id } label: { VStack { Image(systemName:profile.avatar).font(.system(size:48)).frame(width:88,height:88).background(Color.surface,in:RoundedRectangle(cornerRadius:24)); Text(profile.name).foregroundStyle(.primary); if profile.isKids { Text("KIDS").font(.caption2).foregroundStyle(Color.cyanAccent) } } } } }; Spacer(); DemoBadge().padding(.bottom,30) }.padding() }
}

struct MainTabs: View { var body: some View { TabView { HomeView().tabItem { Label("Home",systemImage:"house.fill") }; SearchView().tabItem { Label("Search",systemImage:"magnifyingglass") }; LibraryView().tabItem { Label("My List",systemImage:"bookmark.fill") }; DownloadsView().tabItem { Label("Downloads",systemImage:"arrow.down.circle.fill") }; AccountView().tabItem { Label("Profile",systemImage:"person.crop.circle") } } } }
