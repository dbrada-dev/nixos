{ ... }: {
  xdg.configFile."wireplumber/wireplumber.conf.d/51-disable-hw-volume.conf".text = ''
    monitor.alsa.rules = [
      {
        matches = [
          {
            device.name = "~alsa_card.*"
          }
        ]
        actions = {
          update-props = {
            api.alsa.soft-mixer = true
            api.alsa.ignore-dB = true
          }
        }
      }
    ]
  '';
}
