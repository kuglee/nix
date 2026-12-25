{ ... }:

{
  programs.brave = {
    enable = true;

    extensions = [
      "edlhclhffmclbhgifomamlomnfolnepa" # Elm Debug Helper
    ];

    policies = import ./policies.nix;
  };
}
