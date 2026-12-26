final: prev: {
  ranger = prev.ranger.overrideAttrs (old: {
    pname = "ranger-fm";
  });
}
