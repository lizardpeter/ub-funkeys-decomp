stop();
_parent.setGameVersion("1.0");
this._visible = false;
var gameType = _parent.getGameId();
if(gameType == undefined)
{
   gameType = "23";
}
var UIName = null;
var arrCarNames = new Array();
var course = "Casa_Christo";
var raceStarted = false;
var opponentsNumber = 3;
var tricksCount = 5;
var globalSound = new Sound(this);
switch(gameType)
{
   case "28":
      UIName = "Taejo";
      opponentsNumber = 7;
      tricksCount = 5;
      arrCarNames[0] = "taejo_street";
      arrCarNames[1] = "snake_street";
      arrCarNames[2] = "racerx_street";
      arrCarNames[3] = "mach5_street";
      arrCarNames[4] = "misc1a";
      arrCarNames[5] = "misc1b";
      arrCarNames[6] = "misc2a";
      arrCarNames[7] = "misc2b";
      course = "Casa_Christo";
      break;
   case "23":
      UIName = "CannonballTaylor";
      opponentsNumber = 3;
      tricksCount = 10;
      arrCarNames[0] = "cannonball_race";
      arrCarNames[1] = "misc1a";
      arrCarNames[2] = "misc1b";
      arrCarNames[3] = "misc2a";
      arrCarNames[4] = "misc1a";
      arrCarNames[5] = "misc1a";
      arrCarNames[6] = "misc1b";
      arrCarNames[7] = "misc2a";
      course = "Grand_Prix";
      break;
   case "27":
      UIName = "SnakeOiler";
      opponentsNumber = 7;
      tricksCount = 10;
      arrCarNames[0] = "snake_street";
      arrCarNames[1] = "taejo_street";
      arrCarNames[2] = "racerx_street";
      arrCarNames[3] = "mach5_street";
      arrCarNames[4] = "misc1a";
      arrCarNames[5] = "misc1b";
      arrCarNames[6] = "misc2a";
      arrCarNames[7] = "misc2b";
      course = "Casa_Christo";
      break;
   case "21":
      UIName = "SpeedRacerGP";
      opponentsNumber = 3;
      tricksCount = 5;
      arrCarNames[0] = "mach6_race";
      arrCarNames[1] = "misc1a";
      arrCarNames[2] = "misc1b";
      arrCarNames[3] = "misc2a";
      arrCarNames[4] = "misc1a";
      arrCarNames[5] = "misc1a";
      arrCarNames[6] = "misc1b";
      arrCarNames[7] = "misc2a";
      course = "Grand_Prix";
}
this._lockroot = true;
this.soundsmovieclip.loadMovie(loadPath + "sounds.swf");
terrain.createEmptyMovieClip("worldDetectors",1000);
terrain.worldDetectors.loadMovie(loadPath + course + "_dt.swf");
terrain.createEmptyMovieClip("Tiles",2000);
terrain.Tiles.loadMovie(loadPath + course + "_tl.swf");
terrain.createEmptyMovieClip("backContainer",3000);
terrain.backContainer.loadMovie(loadPath + course + "_obj.swf");
terrain.createEmptyMovieClip("swapContainer",4000);
terrain.createEmptyMovieClip("frontContainer",5000);
terrain.frontContainer.loadMovie(loadPath + course + "_obj.swf");
var h = 0;
while(h <= opponentsNumber)
{
   terrain.swapContainer.createEmptyMovieClip("carro" + h,terrain.swapContainer.getNextHighestDepth());
   terrain.swapContainer["carro" + h].loadMovie(_root.loadPath + "Cars/" + _root.arrCarNames[h] + ".swf");
   h++;
}
trace(UIName);
ui.loadMovie(loadPath + UIName + "_ui.swf");
this.onEnterFrame = function()
{
   var _loc4_ = 0;
   var _loc5_ = 0;
   var _loc3_ = 0;
   while(_loc3_ <= 3)
   {
      _loc4_ += terrain.swapContainer["carro" + _loc3_].getBytesLoaded();
      _loc5_ += terrain.swapContainer["carro" + _loc3_].getBytesTotal();
      if(terrain.swapContainer["carro" + _loc3_].getBytesTotal() <= 0)
      {
         return undefined;
      }
      _loc3_ = _loc3_ + 1;
   }
   if(_loc4_ >= _loc5_ && ui.getBytesLoaded() >= ui.getBytesTotal() && ui.getBytesTotal() > 0 && soundsmovieclip.getBytesLoaded() >= soundsmovieclip.getBytesTotal() && soundsmovieclip.getBytesTotal() > 0 && terrain.Tiles.getBytesLoaded() > 0 && terrain.backContainer.getBytesLoaded() > 0 && terrain.frontContainer.getBytesLoaded() > 0 && terrain.worldDetectors.getBytesLoaded() > 0 && terrain.Tiles.getBytesLoaded() + terrain.backContainer.getBytesLoaded() + terrain.frontContainer.getBytesLoaded() + terrain.worldDetectors.getBytesLoaded() >= terrain.Tiles.getBytesTotal() + terrain.backContainer.getBytesTotal() + terrain.frontContainer.getBytesTotal() + terrain.worldDetectors.getBytesTotal())
   {
      ui.miniMapContainer.loadMovie(_root.loadPath + _root.course + "_map.swf");
      play();
      delete this.onEnterFrame;
   }
};
