{
  pkgs,
  lib,
  config,
  ...
}:
{
  languages = {
    javascript.enable = true;
    javascript.package = pkgs.nodejs_26;
    javascript.npm.enable = true;
    javascript.npm.install.enable = true;
    typescript.enable = true;
  };

  packages = [
    pkgs.tectonic
    pkgs.biber
  ];

  scripts = {
    dev.exec = "npm run dev";
    build.exec = "npm run build";
    check.exec = "npm run check";
    test.exec = "npm run test";
    lint.exec = "npm run lint";
    cv.exec = "cd latex/cv && tectonic -X compile cv.tex && mkdir -p ../../public && cp cv.pdf ../../public/cv.pdf";
  };
}
