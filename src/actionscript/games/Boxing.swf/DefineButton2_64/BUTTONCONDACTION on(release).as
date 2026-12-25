on(release){
   Mouse.show();
   eval("musicLoop" + (level - 1)).stop();
   _parent.menuScreen._x = 1000;
   _parent.removeClips();
   _parent.gotoAndStop("startFrame");
}
