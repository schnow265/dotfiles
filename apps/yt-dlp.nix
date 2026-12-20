{
  ...
}:
{
  programs.yt-dlp = {
    enable = true;
    settings = {
      # Format and paths
      format = "bestvideo+bestaudio";
      remote-components = "ejs:github";
      paths = "~/YouTube/";

      # SponsorBlock
      sponsorblock-mark = "all";
      sponsorblock-remove = "sponsor";

      # Audio
      audio-quality = 0;
      audio-format = "aac";

      # Subtitles
      write-subs = true;
      write-auto-subs = false;
      sub-format = "ass/srt/best";
      embed-subs = true;

      # Embedding
      embed-thumbnail = true;
      embed-chapters = true;

      # Downloaders
      downloader = [
        "aria2c"
        "dash,m3u8:native"
      ];

      # Output
      merge-output-format = "mkv";

      # Post-processing
      postprocessor-args = "video:'-c:v libx265'";
    };
  };
}
