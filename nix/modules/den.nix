{ inputs, ... }:
{
  imports = [ inputs.den.flakeModule ];
  den = {
    hosts = {
      x86_64-linux = {
        desktop = { };
        laptop = { };
      };
      aarch64-darwin = {
        work = { };
      };
    };
    aspects = {
      desktop = {
        nixos = {
          environment = {
            etc = {
              den-marker = {
                text = "managed";
              };
            };
          };
        };
      };
    };
  };
}
