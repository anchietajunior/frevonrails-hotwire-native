import HotwireNative
import UIKit

let rootURL = URL(string: "http://localhost:3001")!

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?
    
    private let tabBarController = HotwireTabBarController()

    private let navigator = Navigator(configuration: .init(
        name: "main",
        startLocation: rootURL
    ))

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        window?.rootViewController = tabBarController
        tabBarController.load(HotwireTab.all)
    }
}

extension HotwireTab {
    static let all = [
        HotwireTab(
            title: "Posts",
            image: UIImage(systemName: "book.pages")!,
            url: rootURL.appending(path: "posts")
        ),

        HotwireTab(
            title: "Home",
            image: UIImage(systemName: "bubble")!,
            url: rootURL.appending(path: "pages/home")
        )
    ]
}
