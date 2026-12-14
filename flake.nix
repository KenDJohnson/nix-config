{
  description = "Darwin systems and standalone Home Manager configurations";

  outputs = {self}: import ./default.nix {
    revision = self.rev or self.dirtyRev or null;
  };
}
