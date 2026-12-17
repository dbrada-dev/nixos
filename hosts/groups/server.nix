{ mod-root, ... }: {
  imports = [
    (mod-root "packages/groups/core-packages.nix")
    (mod-root "packages/fish.nix")
    (mod-root "services/network-manager.nix")
    (mod-root "services/ssh-on.nix")
    (mod-root "system/shell.nix")
    (mod-root "system/tty.nix")
    (mod-root "users/admin.nix")
  ];
}
