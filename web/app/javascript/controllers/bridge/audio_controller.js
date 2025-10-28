import { BridgeComponent } from "@hotwired/hotwire-native-bridge"

export default class extends BridgeComponent {
  static component = "audio"
  static targets = ["audio", "playPauseButton", "playIcon", "pauseIcon", "trackTitle", "trackArtist"]
  static values = {
    playing: { type: Boolean, default: false }
  }

  connect() {
    super.connect()

    // Bind dos event handlers
    this.boundHandlePlay = this.handlePlay.bind(this)
    this.boundHandlePause = this.handlePause.bind(this)

    // Escuta eventos do audio element
    this.audioTarget.addEventListener("play", this.boundHandlePlay)
    this.audioTarget.addEventListener("pause", this.boundHandlePause)
    this.audioTarget.addEventListener("ended", this.boundHandlePause)
    this.audioTarget.addEventListener("error", (e) => {
      console.error("Erro no audio:", e, this.audioTarget.error)
    })

    this.updateButton()
  }

  disconnect() {
    this.audioTarget.removeEventListener("play", this.boundHandlePlay)
    this.audioTarget.removeEventListener("pause", this.boundHandlePause)
    this.audioTarget.removeEventListener("ended", this.boundHandlePause)
    super.disconnect()
  }

  togglePlayPause(event) {
    if (this.playingValue) {
      this.pause()
    } else {
      this.play()
    }
  }

  play() {
    const audio = this.audioTarget

    // Garante que o src está correto (URL completa)
    const fullUrl = new URL(audio.src, window.location.origin).href

    const data = {
      url: fullUrl,
      title: audio.dataset.title || "Untitled",
      artist: audio.dataset.artist || "Unknown Artist",
      artwork: audio.dataset.artwork ? new URL(audio.dataset.artwork, window.location.origin).href : ""
    }

    // Toca o áudio no iOS via bridge
    this.send("play", data, () => {})

    // Também tocar no browser (para funcionar na web e manter eventos)
    audio.play().catch(error => {
      console.error("Erro ao tocar áudio:", error)
    })
  }

  pause() {
    this.send("pause", {}, () => {})
    this.audioTarget.pause()
  }

  handlePlay() {
    this.playingValue = true
    this.updateButton()
  }

  handlePause() {
    this.playingValue = false
    this.updateButton()
  }

  updateButton() {
    if (!this.hasPlayPauseButtonTarget) return

    if (this.playingValue) {
      // Mostrar ícone de pause, esconder ícone de play
      this.playIconTarget.classList.add("hidden")
      this.pauseIconTarget.classList.remove("hidden")
    } else {
      // Mostrar ícone de play, esconder ícone de pause
      this.playIconTarget.classList.remove("hidden")
      this.pauseIconTarget.classList.add("hidden")
    }
  }
}
