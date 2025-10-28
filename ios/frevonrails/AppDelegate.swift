import HotwireNative
import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        let remotePathConfigURL = rootURL.appending(path: "/configurations/ios.json")

        Hotwire.loadPathConfiguration(from: [
            .server(remotePathConfigURL)
        ])
        
        UITabBar.appearance().scrollEdgeAppearance = .init()
        
        Hotwire.registerBridgeComponents([
            ButtonComponent.self,
            MenuComponent.self,
            AudioComponent.self
        ])
        
//        Hotwire.config.backButtonDisplayMode = .minimal
        Hotwire.config.showDoneButtonOnModals = true

        return true
    }
}
