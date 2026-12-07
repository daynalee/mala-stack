import SwiftUI
import SpriteKit

/// App entry. Hosts the SpriteKit scene inside SwiftUI.
/// Create the Xcode project as a SpriteKit Game, then replace its
/// template files with the Sources/ in this folder.
@main
struct MalaStackApp: App {
    var body: some Scene {
        WindowGroup {
            SpriteView(scene: GameScene(size: CGSize(width: 390, height: 844),
                                        level: Level.levels[0]))
                .ignoresSafeArea()
        }
    }
}
