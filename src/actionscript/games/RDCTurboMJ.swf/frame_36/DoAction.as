if(mahjongg.isSingle)
{
   play();
}
else if(g_arrGameSteps.length > 0)
{
   gotoAndPlay("restoreGame");
}
else
{
   gotoAndPlay("startGame");
}
