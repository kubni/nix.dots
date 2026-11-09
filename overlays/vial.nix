final: prev: {
  vial = prev.vial.override {
    appimageTools = prev.appimageTools // {
      wrapType2 = args:
        prev.appimageTools.wrapType2 (args // {
          extraPkgs = pkgs:
            (args.extraPkgs or (_: [ ]) pkgs)
            ++ [ pkgs.libgpg-error ];
        });
    };
  };
}
