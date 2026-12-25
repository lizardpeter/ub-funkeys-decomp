if(!_global.myPandaGame.blnGameStart)
{
   _global.myPandaGame.removeEndRoundEggs();
   _global.myPandaGame.sndNextLevel.start();
}
else
{
   _global.myPandaGame.blnGameStart = false;
   _global.myPandaGame.sndNewGame.start();
   if(!_global.myPandaGame.g_blnRestoreGame)
   {
      _global.myPandaGame.hitWallMessage.play();
   }
}
