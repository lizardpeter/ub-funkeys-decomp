if(g_arrGameSteps.length > 0)
{
   if(g_lvlScoreBoard != null && g_lvlScoreBoard.blnLoaded)
   {
      g_fStartGameStepExecute();
   }
   gotoAndStop("restoreGame");
   play();
}
else
{
   gotoAndStop("startGame");
   play();
}
