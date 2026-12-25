function u_fXMLGameInfo(a_xmlPacket)
{
   for(var _loc3_ in a_xmlPacket.attributes)
   {
      this[_loc3_] = a_xmlPacket.attributes[_loc3_];
   }
   g_numRandomSeed = randomseed;
   var _loc4_ = 60 * Number(timer.substr(3, 2)) + Number(timer.substr(6, 2));
   mcTimer.setTimer(_loc4_);
}
function u_fXMLgamelevel(a_xmlPacket)
{
   g_fStopGameStepExecute();
   var _loc2_ = Number(a_XMLPacket.attributes.userid);
   if(g_blnRestoreGame && _loc2_ == g_objUser.numUserId)
   {
      _global.myMosquitoGame.timer = Number(a_XMLPacket.attributes.timer);
      mcTimer.setTimer(_global.myMosquitoGame.timer);
      points = Number(a_XMLPacket.attributes.pnts);
      level = Number(a_XMLPacket.attributes.nlevel);
      itch = Number(a_XMLPacket.attributes.itch);
      g_numRandomSeed = numOriginalSeed + level;
   }
   g_fStartGameStepExecute();
}
