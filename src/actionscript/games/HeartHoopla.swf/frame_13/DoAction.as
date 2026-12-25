stop();
_parent.gameStart();
g_fCenter(btnMessageBack);
g_fSetGameBackgroundColor("6E7797");
g_fSetGameSize(800, 600);
u_fInitGame();
g_fGameInitialized();
if(g_blnStandAloneGame)
{
   gotoAndStop("syncronize");
}
else
{
   u_fInitGame();
   g_fLoadScoreBoard();
}
