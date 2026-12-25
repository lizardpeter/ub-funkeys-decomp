if(g_arrGameSteps.length > 0)
{
   if(g_lvlScoreBoard != null && g_lvlScoreBoard.blnLoaded)
   {
      g_fStartGameStepExecute();
   }
   gotoAndPlay("restoreGame");
}
else
{
   gotoAndPlay("startGame");
}
