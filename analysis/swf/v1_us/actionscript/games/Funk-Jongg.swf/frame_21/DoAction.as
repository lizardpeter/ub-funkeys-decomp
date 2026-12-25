g_fSendToCSA(g_arrStdAnswersToCSA.gamestarted);
if(g_blnStandAloneGame)
{
   g_fXMLStandAlone("");
   gotoAndStop("startGame");
   play();
}
else if(g_blnPracticeGame)
{
   gotoAndStop("startGame");
   play();
}
else if(g_blnRestoreGame)
{
   g_fStopGameStepExecute();
   gotoAndStop("restoreGame");
   play();
}
else
{
   if(mcSynchronize == undefined)
   {
      attachMovie("mcSynchronize","mcSynchronize",g_numMsgDepth);
      g_fCenter(mcSynchronize);
   }
   if(g_strGameType.substr(1,1) == "2" || g_strGameType.substr(1,1) == "3")
   {
      mcSynchronize.gotoAndStop("server");
   }
   else
   {
      mcSynchronize.gotoAndStop("opponent");
   }
   g_fSendStep(g_arrStdAnswersToCSA.readytogo);
   g_blnStepExecute = true;
   stop();
}
