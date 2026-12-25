on(release){
   Mouse.show();
   eval("musicLoop" + (level - 1)).stop();
   _root.menuScreen._x = 1000;
   _root.removeClips();
   _root.gotoAndStop("startFrame");
}
