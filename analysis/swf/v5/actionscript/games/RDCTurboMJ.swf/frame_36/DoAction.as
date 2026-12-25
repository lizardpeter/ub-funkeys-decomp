if(mahjongg.isSingle)
{
   play();
}
else if(g_arrGameSteps.length > 0)
{
   gotoAndStop("restoreGame");
   play();
}
else
{
   gotoAndStop("startGame");
   play();
}
