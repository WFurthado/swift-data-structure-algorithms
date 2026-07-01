import UIKit

var greeting = "Hello, playground"

protocol ThemeProtocol {
    var color:
}

protocol Button{
    stop, play
}

protocol VideoPlayerCOnfiguration {
    url
    theme
    button
}

protocol BaseVideoPlayer {
    func initPlayer(config: VideoPlayerCOnfiguration)
    func play()
    func pause()
}
