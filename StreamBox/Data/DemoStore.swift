import Foundation
import Observation

@MainActor @Observable final class DemoStore {
    var profiles = [Profile(id:"maya",name:"Maya",avatar:"person.crop.circle.fill",isKids:false,genres:["Sci‑Fi","Mystery"]),Profile(id:"leo",name:"Leo",avatar:"face.smiling.fill",isKids:true,genres:["Kids","Family"]),Profile(id:"arun",name:"Arun",avatar:"figure.hiking",isKids:false,genres:["Action","Thriller"])]
    var selectedProfileID: String? { didSet { UserDefaults.standard.set(selectedProfileID, forKey:"profile") } }
    var watchlist: Set<String> { didSet { save() } }; var progress: [String:PlaybackProgress] { didSet { save() } }; var downloads: [DownloadItem] { didSet { save() } }
    var isPremium = false; var simulateOffline = false; var simulatePlaybackFailure = false; var showDeveloper = false
    init() { selectedProfileID = UserDefaults.standard.string(forKey:"profile"); watchlist = Set(UserDefaults.standard.stringArray(forKey:"watchlist") ?? []); progress = [:]; downloads = []; if let data = UserDefaults.standard.data(forKey:"progress"),let decoded = try? JSONDecoder().decode([String:PlaybackProgress].self,from:data) { progress = decoded }; if let data = UserDefaults.standard.data(forKey:"downloads"),let decoded = try? JSONDecoder().decode([DownloadItem].self,from:data) { downloads = decoded } }
    var selectedProfile: Profile? { profiles.first { $0.id == selectedProfileID } }
    func toggleList(_ item: StreamContent) { if watchlist.contains(item.id) { watchlist.remove(item.id) } else { watchlist.insert(item.id) } }
    func updateProgress(contentID:String, seconds:Double, duration:Double) { guard duration > 0 else { return }; progress[contentID] = .init(seconds:seconds,duration:duration,updatedAt:.now) }
    func startDownload(_ item:StreamContent) { guard downloads.allSatisfy({$0.contentID != item.id}) else{return}; downloads.append(.init(id:UUID().uuidString,contentID:item.id,title:item.title,progress:0,state:.queued)); let id = item.id; Task { for i in 1...10 { try? await Task.sleep(for:.milliseconds(180)); guard let index = self.downloads.firstIndex(where:{$0.contentID == id}) else{return}; self.downloads[index].state = .downloading; self.downloads[index].progress = Double(i)/10 }; if let i = self.downloads.firstIndex(where:{$0.contentID == id}) { self.downloads[i].state = .completed } } }
    func canPlay(_ item:StreamContent) -> Bool { item.tier == .free || isPremium }
    func save() { UserDefaults.standard.set(Array(watchlist),forKey:"watchlist"); if let data = try? JSONEncoder().encode(progress) { UserDefaults.standard.set(data,forKey:"progress") }; if let data = try? JSONEncoder().encode(downloads) { UserDefaults.standard.set(data,forKey:"downloads") } }
}
