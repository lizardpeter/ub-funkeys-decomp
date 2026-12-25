function u_fXMLGameInfo(a_xmlPacket)
{
   var _loc1_ = a_xmlPacket;
   var _loc2_ = this;
   for(var _loc3_ in _loc1_.attributes)
   {
      _loc2_[_loc3_] = _loc1_.attributes[_loc3_];
   }
   g_numRandomSeed = randomseed;
   var numSeconds = 60 * Number(timer.substr(3,2)) + Number(timer.substr(6,2));
   mcTimer.setTimer(numSeconds);
   numTotalTime = numSeconds;
   numRounds = Number(_loc1_.attributes.rounds);
   blnShowSolution = g_fStr2Bln(_loc1_.attributes.showsolutions.toLowerCase());
   strNumberOfLetters = _loc1_.attributes.numberofletters;
}
function u_fXMLNewWord(a_xmlPacket)
{
   var _loc1_ = a_xmlPacket;
   g_fStopGameStepExecute();
   var _loc2_ = Number(_loc1_.attributes.userid);
   var _loc3_;
   if(g_blnRestoreGame && _loc2_ == g_objUser.numUserId)
   {
      var numTimer = Number(_loc1_.attributes.timer);
      _loc3_ = Number(_loc1_.attributes.score);
      var strWord = String(_loc1_.attributes.word).toUpperCase();
      var blnBonus = Boolean(_loc1_.attributes.bonus);
      fCheckNewWord(strWord,blnBonus);
      mcAvatar.setScore(_loc3_);
      fShowScore(mcAvatar.getScore());
      mcTimer.setTimer(numTimer);
   }
   g_fStartGameStepExecute();
}
function u_fXMLNewRound(a_xmlPacket)
{
   g_fStopGameStepExecute();
   var _loc1_ = Number(a_XMLPacket.attributes.userid);
   var _loc2_;
   if(g_blnRestoreGame && _loc1_ == g_objUser.numUserId)
   {
      _loc2_ = Number(a_XMLPacket.attributes.score);
      mcAvatar.setScore(_loc2_);
      fShowScore(mcAvatar.getScore());
      fNextRound();
   }
   g_fStartGameStepExecute();
}
