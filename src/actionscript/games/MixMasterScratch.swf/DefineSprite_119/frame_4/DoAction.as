numTotal = _root.soundClip.getBytesTotal();
numLoaded = _root.soundClip.getBytesLoaded();
numPercent = Math.floor(numLoaded * 100 / numTotal);
beamer._width = 350 * (numPercent / 100);
trace("LEVEL NUM" + _root.level);
trace("I\'ve loaded " + beamer._width);
beamer._x = -7;
gotoAndPlay(3);
