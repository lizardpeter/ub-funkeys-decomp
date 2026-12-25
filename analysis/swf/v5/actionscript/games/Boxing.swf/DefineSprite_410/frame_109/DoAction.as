if(strikeMc._visible)
{
   _parent.heroDazeLevel += 1.5;
}
else
{
   _parent.heroDazeLevel += 3;
}
if(_parent.heroDazeLevel > _parent.hitsToDazeHero && _parent._nGameMode == 0 && _parent.heroAction != "knockedOut")
{
   _parent.heroAction = "dazed";
   _parent.heroDazeLevel = 0;
   this.gotoAndPlay("dazedFrame");
}
