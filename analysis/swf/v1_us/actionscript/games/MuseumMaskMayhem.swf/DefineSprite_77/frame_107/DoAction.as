if(_parent.imPaused)
{
   gotoAndPlay(106);
}
else
{
   stop();
   this._y = -1000;
   _global.myRevengeGame.start_level();
}
