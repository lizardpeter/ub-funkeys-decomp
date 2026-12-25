if(_root.iLevelPauseTimer.seconds() > 3)
{
   _root.gLevel += 1;
   _root.gotoAndPlay("NextLevel");
}
