final: super:
let
  pkgs = super.pkgs;
in
{
  # Text-to-speech on a HomePod over AirPlay (RAOP), via macOS `say` + pyatv.
  #
  #   echo "coucou" | homepod-say
  #   homepod-say -v Thomas "le café est prêt"
  #   HOMEPOD_HOST=10.94.1.42 homepod-say "hello"
  #
  # Arguments are passed straight to `say`, which reads stdin when no text is
  # given. pyatv cannot decode WAV from a pipe (miniaudio needs to seek), hence
  # the temp file.
  homepod-say = pkgs.writeShellApplication {
    name = "homepod-say";
    runtimeInputs = [ pkgs.python3Packages.pyatv ];
    text = ''
      # HomePod mini "Bureau"
      host="''${HOMEPOD_HOST:-10.94.1.128}"

      tmp="$(mktemp -d)"
      trap 'rm -rf "$tmp"' EXIT

      /usr/bin/say --file-format=WAVE --data-format=LEI16@44100 -o "$tmp/speech.wav" "$@"
      atvremote --scan-hosts "$host" --protocol raop stream_file="$tmp/speech.wav"
    '';
    meta.platforms = pkgs.lib.platforms.darwin;
  };
}
