function u_fXMLGameInfo(a_xmlPacket)
{
   var _loc1_ = a_xmlPacket;
   var _loc2_ = this;
   for(var _loc3_ in _loc1_.attributes)
   {
      _loc2_[_loc3_] = _loc1_.attributes[_loc3_];
   }
   g_numRandomSeed = randomseed;
   var numSeconds = 60 * Number(timer.substr(3, 2)) + Number(timer.substr(6, 2));
   mcTimer.setTimer(numSeconds);
}
function u_fXMLgamelevel(a_xmlPacket)
{
   var _loc1_ = a_xmlPacket;
   g_fStopGameStepExecute();
   var _loc2_ = Number(_loc1_.attributes.userid);
   if(g_blnRestoreGame && _loc2_ == g_objUser.numUserId)
   {
      mcTimer.setTimer(Number(_loc1_.attributes.timer));
      pnts = Number(_loc1_.attributes.pnts);
      current_level = Number(_loc1_.attributes.nlevel);
   }
   g_fStartGameStepExecute();
}
