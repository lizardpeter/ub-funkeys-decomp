this.onEnterFrame = null;
this.onEnterFrame = function()
{
   fRemovingTiles();
   if(isTimeOutOn && !_root.isPaused && mahjongg.isSingle)
   {
      if(getTimer() - numFreeze >= 8000)
      {
         fAntiFreeze();
         CLogger.trace("1    " + numFreeze);
         mcTimer.startTimer();
      }
   }
};
if(!cGamePlugin._bLobby && _bFirstGame)
{
   _bFirstGame = false;
}
singleServer.joinGame();
