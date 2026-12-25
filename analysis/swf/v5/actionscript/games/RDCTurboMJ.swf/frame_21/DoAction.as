if(mahjongg.isSingle)
{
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
   }
   g_fCenter(mcSynchronize);
   mcSynchronize.gotoAndStop("opponent");
   g_fSendStep(g_arrStdAnswersToCSA.readytogo);
   g_blnStepExecute = true;
   stop();
}
