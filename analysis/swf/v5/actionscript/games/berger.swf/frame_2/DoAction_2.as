function u_fXMLGameInfo(a_xmlPacket)
{
   for(var _loc3_ in a_xmlPacket.attributes)
   {
      this[_loc3_] = a_xmlPacket.attributes[_loc3_];
   }
   g_numRandomSeed = randomseed;
   var _loc4_ = 60 * Number(timer.substr(3,2)) + Number(timer.substr(6,2));
   mcTimer.setTimer(_loc4_);
   mcAvatar.numDecks = decks;
   numCardPreview = Number(previewcard);
   blnWithBonus = g_fStr2Bln(bonuscards);
   blnShowTotals = g_fStr2Bln(showtotals);
   blnBust = g_fStr2Bln(bust);
}
function u_fXMLMoveCard(a_XMLPacket)
{
   g_fStopGameStepExecute();
   var numUserId = Number(a_XMLPacket.attributes.userid);
   if(g_blnRestoreGame && numUserId == g_objUser.numUserId)
   {
      var numTimer = Number(a_XMLPacket.attributes.timer);
      var numScore = Number(a_XMLPacket.attributes.score);
      var strCardName = String(a_XMLPacket.attributes.card);
      var numStack = String(a_XMLPacket.attributes.stack);
      if(eval(strCardName) != undefined && eval(strCardName) == objWasteCard)
      {
         fReleaseColumn(arrColumns[numStack]);
      }
      mcTimer.setTimer(numTimer);
   }
   g_fStartGameStepExecute();
}
function u_fXMLWasteCard(a_XMLPacket)
{
   g_fStopGameStepExecute();
   var numUserId = Number(a_XMLPacket.attributes.userid);
   if(g_blnRestoreGame && numUserId == g_objUser.numUserId)
   {
      var numTimer = Number(a_XMLPacket.attributes.timer);
      var numScore = Number(a_XMLPacket.attributes.score);
      var strCardName = String(a_XMLPacket.attributes.card);
      if(eval(strCardName) != undefined && eval(strCardName) == objWasteCard)
      {
         fReleaseWastePile();
      }
      mcTimer.setTimer(numTimer);
   }
   g_fStartGameStepExecute();
}
function u_fXMLNextDeck(a_XMLPacket)
{
   g_fStopGameStepExecute();
   var _loc1_ = Number(a_XMLPacket.attributes.userid);
   var _loc3_;
   var _loc4_;
   if(g_blnRestoreGame && _loc1_ == g_objUser.numUserId)
   {
      _loc3_ = Number(a_XMLPacket.attributes.timer);
      _loc4_ = Number(a_XMLPacket.attributes.score);
      fNextDeck();
      mcTimer.setTimer(_loc3_);
   }
   g_fStartGameStepExecute();
}
function u_fXMLPassCard(a_XMLPacket)
{
   g_fStopGameStepExecute();
   var numUserId = Number(a_XMLPacket.attributes.userid);
   if(numUserId != g_objUser.numUserId)
   {
      var strCardName = String(a_XMLPacket.attributes.card);
      var objCard = eval(strCardName);
      if(objCard != undefined)
      {
         var numStack = -1;
         var i = 0;
         while(i < arrColumns.length)
         {
            if(arrColumns[i].numScore1 + objCard.score1 <= 20 || arrColumns[i].numScore2 + objCard.score2 <= 20)
            {
               numStack = i;
               break;
            }
            i++;
         }
         if(numStack >= 0)
         {
            var objColumn = arrColumns[numStack];
            attachMovie("Card",strCardName + "_pass",500,{name:strCardName + "_pass",suit:objCard.suit,value:objCard.value,enable:false,step:0,column:objColumn.index,type:"deck",pass:false});
            var newCard = eval(strCardName + "_pass");
            newCard.attachMovie(strCardName,"_c",1);
            objColumn.arrCards.push(newCard);
            newCard.depth = 1000 + 100 * objColumn.index + objColumn.arrCards.length;
            newCard.swapDepths(newCard.depth);
            newCard.score1 = objCard.score1;
            newCard.score2 = objCard.score2;
            newCard.posX = newCard._x = objColumn._x;
            newCard.posY = newCard._y = objColumn._y + 50 + 23 * (objColumn.arrCards.length - 1);
            newCard._visible = true;
            var newColor = new Color(newCard);
            newColor.setTransform(objColorTransform);
            if(!g_blnRestoreGame)
            {
               newCloseMsg(objColumn,"surprize");
            }
         }
      }
   }
   g_fStartGameStepExecute();
}
