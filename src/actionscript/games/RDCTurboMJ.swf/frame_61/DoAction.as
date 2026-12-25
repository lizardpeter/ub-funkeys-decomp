function tz()
{
   singleServer.shuffle();
}
stop();
_parent.gameStart();
fShowAllTiles();
u_fStartGame();
singleServer.setTime(true, mahjongg.numMoveTime / 2);
singleServer.shuffle();
if(blnUserLeave)
{
   cGamePlugin.gameOver(4);
}
