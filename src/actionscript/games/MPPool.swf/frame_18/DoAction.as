table.mcHeadLine._visible = false;
if(_bFirstGame)
{
   _bFirstGame = false;
}
if(waitingForOpponent == undefined)
{
   attachMovie("waitingForOpponent", "waitingForOpponent", UtilsClasses.CDepthManager.nWaitingForOpponentDepth);
}
play();
