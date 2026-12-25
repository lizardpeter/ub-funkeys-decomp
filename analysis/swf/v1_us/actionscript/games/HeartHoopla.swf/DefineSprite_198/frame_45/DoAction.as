gotoAndStop(1);
_global.myPandaGame._nextLevel();
if(_global.myPandaGame.g_blnRestoreGame)
{
   _global.myPandaGame.g_blnRestoreGame = false;
   _global.myPandaGame.mcTimer.timesRunOut = _global.myPandaGame.g_fGameOver;
   _global.myPandaGame.mcTimer.startTimer();
}
