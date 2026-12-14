{ mod-root, pkgs, ... }: {
  imports = [
    (mod-root "packages/starship.nix")
  ];

  environment = {
    systemPackages = with pkgs; [
      bat
      eza
      libarchive
    ];

    shellAliases = {
      da = "date +'%Y-%m-%dT%H:%M:%S%z'";
      ls = "eza -lhgM --color=always --group-directories-first";
      la = "eza -alhgM --color=always --group-directories-first";
      cat = "bat -p";
      archive = "bsdtar -acvf";
      extract = "bsdtar -xvf";
      lsblk = "lsblk --sort name --tree -o name,type,size,maj:min,rm,ro,mountpoints";
      lsblkp = "lsblk --sort name --tree -o name,type,fstype,size,uuid,maj:min,rm,ro,mountpoints";
    };
  };
}
