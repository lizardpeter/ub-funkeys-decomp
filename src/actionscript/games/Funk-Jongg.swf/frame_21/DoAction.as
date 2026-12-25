g_fSendToCSA(g_arrStdAnswersToCSA.gamestarted);
if(g_blnStandAloneGame)
{
   g_fXMLStandAlone("");
   gotoAndPlay("startGame");
}
else if(g_blnPracticeGame)
{
   gotoAndPlay("startGame");
}
else if(g_blnRestoreGame)
{
   g_fStopGameStepExecute();
   gotoAndPlay("restoreGame");
}
else
{
   if(mcSynchronize == undefined)
   {
      attachMovie("mcSynchronize", "mcSynchronize", g_numMsgDepth);
      g_fCenter(mcSynchronize);
   }
   if(g_strGameType.substr(1, 1) == "2" || g_strGameType.substr(1, 1) == "3")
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
