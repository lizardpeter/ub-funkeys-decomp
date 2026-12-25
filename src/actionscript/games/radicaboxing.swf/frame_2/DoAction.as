stop();
var path_s = this._parent == undefined ? "" : "games/";
_parent.gameStart();
bar.onEnterFrame = function()
{
   numTotal = Math.floor(getBytesTotal());
   numLoaded = Math.floor(getBytesLoaded());
   numPercent = Math.floor(numLoaded * 100 / numTotal);
   this.bar._x = numPercent - 50;
   trace("running" + numPercent);
   if(numPercent > 99)
   {
      play();
   }
};
