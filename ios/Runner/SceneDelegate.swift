import Flutter
import UIKit
import app_links
import fluxer_handoff
import receive_sharing_intent

class SceneDelegate: FlutterSceneDelegate {
    override func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        _ = ReceiveSharingIntentPlugin.instance.scene(
            scene,
            willConnectTo: session,
            options: connectionOptions
        )
        for userActivity in connectionOptions.userActivities {
            forwardHandoff(userActivity)
        }
        super.scene(scene, willConnectTo: session, options: connectionOptions)
    }

    override func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
        if ReceiveSharingIntentPlugin.instance.scene(scene, openURLContexts: URLContexts) {
            return
        }
        super.scene(scene, openURLContexts: URLContexts)
    }

    override func scene(_ scene: UIScene, continue userActivity: NSUserActivity) {
        if forwardHandoff(userActivity) {
            return
        }
        super.scene(scene, continue: userActivity)
    }

    @discardableResult
    private func forwardHandoff(_ userActivity: NSUserActivity) -> Bool {
        guard let url = FluxerHandoff.url(from: userActivity) else {
            return false
        }
        AppLinks.shared.handleLink(url: url)
        return true
    }
}
