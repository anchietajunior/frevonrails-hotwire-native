import HotwireNative
import AVFoundation
import MediaPlayer
import UIKit

public final class AudioComponent: BridgeComponent {
    override public nonisolated class var name: String { "audio" }

    private var player: AVPlayer?
    private var currentItem: AVPlayerItem?

    override public func onReceive(message: Message) {
        switch message.event {
        case "play":
            playAudio(from: message)
        case "pause":
            pauseAudio()
        default:
            break
        }
    }

    private func playAudio(from message: Message) {
        guard let data: AudioData = message.data() else { return }
        guard let url = URL(string: data.url) else { return }

        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        try? AVAudioSession.sharedInstance().setActive(true)

        currentItem = AVPlayerItem(url: url)
        player = AVPlayer(playerItem: currentItem)
        player?.play()

        configureNowPlaying(data: data)
    }

    private func pauseAudio() {
        player?.pause()
        updatePlaybackState(isPlaying: false)
    }

    private func configureNowPlaying(data: AudioData) {
        var info: [String: Any] = [
            MPMediaItemPropertyTitle: data.title,
            MPMediaItemPropertyArtist: data.artist ?? "",
        ]

        MPNowPlayingInfoCenter.default().nowPlayingInfo = info
        updatePlaybackState(isPlaying: true)
    }

    private func updatePlaybackState(isPlaying: Bool) {
        MPNowPlayingInfoCenter.default().nowPlayingInfo?[MPNowPlayingInfoPropertyPlaybackRate] = isPlaying ? 1.0 : 0.0
    }
}

// MARK: - Models
private extension AudioComponent {
    struct AudioData: Decodable {
        let url: String
        let title: String
        let artist: String?
        let artwork: String
    }
}
