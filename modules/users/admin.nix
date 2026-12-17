{ ... }: {
  users.users.admin = {
    isNormalUser = true;
    description = "Admin";
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
  };
}
