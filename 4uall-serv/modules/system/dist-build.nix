{ pkgs, ... }:

{
  # Включаем удалённые сборки
  nix.distributedBuilds = true;

  # Builder самостоятельно скачивает зависимости из своих кешей
  nix.settings.builders-use-substitutes = true;

  nix.buildMachines = [
    {
      hostName = "nixos.hyena-perch.ts.net";

      sshUser = "hxteher";
      sshKey = "/root/.ssh/nix-builder";

      system = "x86_64-linux";
      protocol = "ssh-ng";

      # Один большой процесс сборки
      maxJobs = 1;

      # Признак поддержки тяжёлых сборок
      supportedFeatures = [
        "big-parallel"
        # "nixos-test"
        # "kvm"
      ];

      # Отправляем сюда только derivations,
      # которым действительно нужна эта возможность
      # mandatoryFeatures = [
      #   "big-parallel"
      # ];
    }
  ];
}
