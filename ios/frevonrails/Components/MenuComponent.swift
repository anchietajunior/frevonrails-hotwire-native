import HotwireNative
import UIKit

public final class MenuComponent: BridgeComponent {
    override public nonisolated class var name: String { "menu" }

    override public func onReceive(message: Message) {
        switch message.event {
        case "connect":
            addMenuButton(from: message)
        case "disconnect":
            removeMenuButton()
        default:
            break
        }
    }

    private func addMenuButton(from message: Message) {
        guard let data: MenuData = message.data() else { return }
        guard let viewController = delegate?.destination as? UIViewController else { return }

        var actions: [UIAction] = []
        for (index, item) in data.items.enumerated() {
            let image = UIImage(systemName: item.iosImage ?? "")
            let action = UIAction(title: item.title, image: image) { [weak self] _ in
                self?.reply(to: "connect", with: SelectionData(index: index))
            }
            actions.append(action)
        }

        let button = UIBarButtonItem(
            image: UIImage(systemName: "ellipsis.circle"),
            menu: UIMenu(children: actions)
        )

        viewController.navigationItem.rightBarButtonItem = button
    }

    private func removeMenuButton() {
        guard let viewController = delegate?.destination as? UIViewController else { return }
        viewController.navigationItem.rightBarButtonItem = nil
    }
}

// MARK: - Models
private extension MenuComponent {
    struct MenuData: Decodable {
        let items: [Item]
    }

    struct Item: Decodable {
        let title: String
        let iosImage: String?
        let androidImage: String?
    }

    struct SelectionData: Encodable {
        let index: Int
    }
}
