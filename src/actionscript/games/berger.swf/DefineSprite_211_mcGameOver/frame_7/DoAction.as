if(getTimer() - numStartInterval < 5000)
{
   gotoAndStop("loop");
   play();
}
else
{
   if(_parent.g_blnPracticeGame)
   {
      _parent.g_fSendToCSA(_parent.g_arrStdAnswersToCSA.gamefinished);
      _parent.gotoAndStop("gameOverFrame");
   }
   else
   {
      var numType = Number(_parent.g_strGameType.substr(1,1));
      if(numType == 2 || numType == 3)
      {
         _parent.g_fSendStep("<scoreboard><gameranswer answer=\"0\"/></scoreboard>");
         _parent.g_fSendToCSA(_parent.g_arrStdAnswersToCSA.gamefinished);
      }
   }
   _parent.g_fStartGameStepExecute();
   stop();
}
