/**
 * AV playback view model
 */
export class AVViewModel {
  private isPlaying: boolean = false;
  private currentTime: number = 0;
  private duration: number = 0;
  private playbackSpeed: number = 1.0;
  private volume: number = 1.0;

  getIsPlaying(): boolean {
    return this.isPlaying;
  }

  setIsPlaying(playing: boolean): void {
    this.isPlaying = playing;
  }

  getCurrentTime(): number {
    return this.currentTime;
  }

  setCurrentTime(time: number): void {
    this.currentTime = time;
  }

  getDuration(): number {
    return this.duration;
  }

  setDuration(dur: number): void {
    this.duration = dur;
  }

  getPlaybackSpeed(): number {
    return this.playbackSpeed;
  }

  setPlaybackSpeed(speed: number): void {
    this.playbackSpeed = speed;
  }

  getVolume(): number {
    return this.volume;
  }

  setVolume(vol: number): void {
    this.volume = Math.max(0, Math.min(1, vol));
  }

  togglePlayback(): boolean {
    this.isPlaying = !this.isPlaying;
    return this.isPlaying;
  }

  seekTo(time: number): void {
    this.currentTime = Math.max(0, Math.min(time, this.duration));
  }

  reset(): void {
    this.isPlaying = false;
    this.currentTime = 0;
    this.duration = 0;
    this.playbackSpeed = 1.0;
    this.volume = 1.0;
  }
}
