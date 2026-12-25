function onLoadInit(mc)
{
}
function HandleMessage(msg)
{
   _global.echo("---HandleMessage: msg = " + msg);
   GameWorld.Instance.OnMessageReceived(msg);
}
function gameOverFight(_nR, _nA)
{
   _global.echo("---gameOverFight: _nR = " + _nR + "---gameOverFight: _nA = " + _nA);
   _global.echo("---nPlayerScore = " + container.MC_GameWorld.nPlayerScore + "---nOpponentScore = " + container.MC_GameWorld.nOpponentScore);
   _parent.gameOver(container.MC_GameWorld.nPlayerScore,container.MC_GameWorld.nOpponentScore,_nR);
   GameWorld.Instance.MSGHND_GameOver(_nR,_nA);
}
function gameLoaded(_mc)
{
   _global.echo("[gameLoaded]");
   _mc.createEmptyMovieClip("mcCatch",-100);
   _mc.createEmptyMovieClip("mcWaiter",-101);
   _mc.mcCatch._x = -1000;
   _mc.mcCatch.loadMovie("games/fight/catch.swf");
   _mc.mcWaiter.parent = this;
   _mc.mcWaiter.onEnterFrame = function()
   {
      _global.echo("TOTAL = " + this._parent.mcCatch.getBytesTotal());
      _global.echo("LOADED = " + this._parent.mcCatch.getBytesLoaded());
      if(this._parent.mcCatch.getBytesLoaded() == this._parent.mcCatch.getBytesTotal() && this._parent.mcCatch.getBytesTotal() > 20)
      {
         this.parent.LetsGo(this._parent);
         this.onEnterFrame = null;
      }
   };
}
function LetsGo(_mc)
{
   _global.echo("[LetsGo]");
   var _loc4_ = _parent.getGamePlugin();
   _loc4_.setStage(this);
   var _loc8_ = Number(_loc4_.sPID);
   var _loc7_ = Number(_loc4_.sBID);
   var _loc12_ = _loc4_.sHandler;
   _global.echo("--------> ------- : _parent.getUserAvatar = " + _parent.getUserName() + " _parent.getOpponentAvatar = " + _parent.getOpponentName());
   _global.echo("---cAPI._nMyIndex = " + _loc4_._nMyIndex);
   GameWorld.Instance.Setup(_loc4_,_loc8_,_loc7_,_loc12_,_mc);
   var _loc9_;
   var _loc11_;
   var _loc13_;
   var _loc10_;
   if(_loc4_._nMyIndex == 0)
   {
      _loc9_ = _parent.getUserAvatar().id;
      _loc11_ = _parent.getOpponentAvatar().id;
      _loc13_ = _parent.getUserName();
      _loc10_ = _parent.getOpponentName();
   }
   if(_loc4_._nMyIndex == 1)
   {
      _loc9_ = _parent.getOpponentAvatar().id;
      _loc11_ = _parent.getUserAvatar().id;
      _loc13_ = _parent.getOpponentName();
      _loc10_ = _parent.getUserName();
   }
   GameWorld.Instance.MSGHND_Join(_loc7_,_loc4_._nMyIndex,_loc9_,_loc11_,6,_loc4_._rUser.userId);
   GameWorld.Instance.setNamesPlayers(_loc13_,_loc10_);
   _global.echo("_parent.setChatBubbleCrds = " + _parent.setChatBubbleCrds,1);
   var _loc6_ = new Object();
   var _loc5_ = new Object();
   _loc6_.x = 100;
   _loc6_.y = 520;
   _loc5_.x = 710;
   _loc5_.y = 520;
   if(_loc4_._nMyIndex == 0)
   {
      _global.echo("_parent.setChatBubbleCrds ({x:" + _loc6_.x + ",y:" + _loc6_.y + "}, {x:" + _loc5_.x + ",y:" + _loc5_.y + "}) ",1);
      _parent.setChatBubbleCrds(_loc6_,_loc5_);
   }
   else if(_loc4_._nMyIndex == 1)
   {
      _global.echo("_parent.setChatBubbleCrds ({x:" + _loc5_.x + ",y:" + _loc5_.y + "},{x:" + _loc6_.x + ",y:" + _loc6_.y + "}) ",1);
      _parent.setChatBubbleCrds(_loc5_,_loc6_);
   }
   _parent.setChatMenuCrds({x:790,y:150});
   _parent.gameStart(true);
}
function gamePause(bPause)
{
   container.setStartRound(bPause);
   if(bPause)
   {
      container.hold_moves("all");
      container.hold_clock = true;
   }
   else
   {
      container._sCheckTypeof = "";
      container.hold_clock = false;
      container.continue_moves();
   }
}
function clickOnPlayAgain()
{
   _global.echo("INITIALIZE : playAgainFight = ");
   GameWorld.Instance.PlayAgain();
   if(_parent.getGameMode() == 0)
   {
      _parent.gameStart(true);
   }
}
var container = createEmptyMovieClip("container",getNextHighestDepth());
var mcLoader = new MovieClipLoader();
if(_parent.getGameMode() == 0)
{
   mcLoader.loadClip("games/FFSP.swf",container);
}
if(_parent.getGameMode() == 1)
{
   mcLoader.addListener(this);
   mcLoader.loadClip("games/FFMP.swf",container);
}
