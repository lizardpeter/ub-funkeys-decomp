stop();
trace("titleframe");
if(!MyApp._oConnector._bLobby && _bFirstGame)
{
   _bFirstGame = false;
   MyApp._oConnector.sendJoin();
}
