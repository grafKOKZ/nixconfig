# /etc/nixos/ki-lokal.nix
# Lokales KI-Recherche-System: Ollama (ROCm) + Open WebUI + SearXNG
# Geprüft gegen: NixOS 26.11 (stable) und nixpkgs unstable, Stand 11.12.2026
# Zum Einbinden in /etc/nixos/configuration.nix:  imports = [ ./ki-lokal.nix ];
{ pkgs, ... }:

{
  # Open WebUI ist in nixpkgs als nicht frei markiert (Lizenz: free = false).
  # Ohne diese Freigabe scheitert der Build von open-webui.

  # GPU-Grundlage: amdgpu-Kernelmodul (im Standardkernel enthalten) + Firmware + Mesa-Stack.
  # Falls diese beiden Optionen in der configuration.nix bereits gesetzt sind:
  # die beiden Zeilen hier entfernen (jede Option darf nur einmal gesetzt werden).
  systemd.services.open-webui.serviceConfig.ReadWritePaths = [
    "/var/lib/open-webui-pdfs"
  ];

  # ------------------------------ OLLAMA ------------------------------
  services.ollama = {
    enable = true;

    # AMD-GPU-Beschleunigung. HINWEIS: Die frühere Option
    # services.ollama.acceleration wurde aus nixpkgs entfernt.
    # Auf aktuellem Stand ist nur noch die Paketwahl richtig:
    package = pkgs.ollama-rocm;

    # Qwen3 14B wird beim Dienststart im Hintergrund geladen
    # (systemd-Unit ollama-model-loader.service, ollama pull, ~9,3 GB).

    environmentVariables = {
      # Ollama-Default wäre 4096; 16384 passt komfortabel in 16 GB VRAM.
      OLLAMA_CONTEXT_LENGTH = "32768";
      OLLAMA_FLASH_ATTENTION = "1";
      OLLAMA_KV_CACHE_TYPE = "q8_0";
    };

    # host/port bewusst auf den Modul-Defaults lassen:
    # 127.0.0.1:11434 (kein Netzwerk-Exposure, API ohne Auth).

    # rocmOverrideGfx bewusst NICHT gesetzt: gfx1200 (RX 9060 XT)
    # wird von pkgs.ollama-rocm nativ mitgebaut. Ein Override wie
    # HSA_OVERRIDE_GFX_VERSION=11.0.0 ist auf RDNA4 kontraproduktiv.
  };

  # ---------------------------- OPEN WEBUI ----------------------------
  services.open-webui = {
    enable = true;
    host = "127.0.0.1";
    port = 8080;

    package = pkgs.open-webui.overridePythonAttrs (old: {
      dependencies = old.dependencies ++ [
        pkgs.python314Packages.fpdf2
      ];
    });

    environment = {

      PDF_FONT_PATH =
      "${pkgs.dejavu_fonts}/share/fonts/truetype/DejaVuSans.ttf";
      # Datenschutz-Defaults des NixOS-Moduls explizit erhalten,
      # da das environment-Attribut den Modul-Default ERSETZT:
      SCARF_NO_ANALYTICS = "True";
      DO_NOT_TRACK = "True";
      ANONYMIZED_TELEMETRY = "False";

      # Ollama-Anbindung (moderner Name; OLLAMA_API_BASE_URL ist Legacy):
      OLLAMA_BASE_URL = "http://127.0.0.1:11434";

      # Websuche über das lokale SearXNG (alle drei Vars sind Pflicht):
      ENABLE_WEB_SEARCH = "True";
      WEB_SEARCH_ENGINE = "searxng";
      SEARXNG_QUERY_URL = "http://127.0.0.1:8888/search?q=<query>";

      # Optional: Anzahl ausgewerteter Suchergebnisse (Default 3):

      # SSRF-Schutz: ENABLE_LOCAL_WEB_FETCH NICHT setzen (Default false).
      # Damit kann der Web-Abruf keine internen/lokalen IPs erreichen.
    };
  };

  # ----------------------------- SEARXNG ------------------------------
  services.searx = {
  enable = true;
  environmentFile = "/var/lib/searx/secret.env";   # enthält: SEARX_SECRET_KEY=<zufällig, 40+ Zeichen>
  settings = {
    use_default_settings = true;
    server = {
      secret_key = "$SEARX_SECRET_KEY";   # envsubst-Syntax, nicht @VAR@
      bind_address = "127.0.0.1";
      port = 8888;                        # int
      limiter = false;                    # bool (sonst blockiert der Limiter die API)
    };
    search.formats = [ "html" "json" ];   # Liste — Voraussetzung für Open WebUI
  };
};
}
