{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.glacial = inputs.nixpkgs.lib.nixosSystem {
    modules = [self.nixosModules.glacialConfiguration];
  };
}
