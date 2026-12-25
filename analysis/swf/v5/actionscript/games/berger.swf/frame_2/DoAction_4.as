function fInitColumns()
{
   arrColumns.splice(0);
   var i = 0;
   while(i < numColumnCount)
   {
      var objColumn = eval("mcStack" + i);
      objColumn.index = i;
      objColumn.numScore1 = 0;
      objColumn.numScore2 = 0;
      objColumn.available = true;
      objColumn.state = "normal";
      objColumn.arrCards = new Array();
      objColumn.arrIces = new Array();
      objColumn._visible = false;
      objColumn.mcTotal._visible = blnShowTotals;
      objColumn.icenum = 0;
      arrColumns.push(objColumn);
      var objButton = eval("mcPlayButton" + i);
      objButton.index = i;
      objButton._visible = false;
      i++;
   }
}
function fCreateDeck()
{
   var _loc2_ = 0;
   while(_loc2_ < arrCards.length)
   {
      arrCards[_loc2_].removeMovieClip();
      _loc2_ = _loc2_ + 1;
   }
   arrCards.splice(0);
   _loc2_ = 1;
   var _loc1_;
   var _loc3_;
   var _loc4_;
   while(_loc2_ <= 10)
   {
      _loc1_ = 0;
      while(_loc1_ < arrSuit.length)
      {
         _loc3_ = arrSuit[_loc1_] + _loc2_;
         _loc4_ = arrCards.length;
         newCard = attachMovie("Card",_loc3_ + "_card",(_loc1_ + 1) * 100 + _loc2_,{name:_loc3_ + "_mc",suit:arrSuit[_loc1_],value:_loc2_,enable:false,step:0,column:-1,type:"deck",pass:false});
         newCard.attachMovie(_loc3_,"_c",1);
         newCard.depth = (_loc1_ + 1) * 100 + _loc2_;
         newCard._x = arrCards[_loc4_].posX = numDeckX;
         newCard._y = arrCards[_loc4_].posY = numDeckY;
         newCard._visible = false;
         newCard.score1 = newCard.score2 = _loc2_;
         arrCards.push(newCard);
         _loc1_ = _loc1_ + 1;
      }
      _loc2_ = _loc2_ + 1;
   }
}
function fShuffleDeck()
{
   var _loc4_;
   var _loc2_;
   arrDeck = arrCards.slice(0);
   var _loc5_ = arrDeck.length;
   var _loc1_ = 0;
   var _loc3_;
   while(_loc1_ < arrDeck.length)
   {
      arrDeck[_loc1_].depth = 100 + _loc1_;
      arrDeck[_loc1_].enable = false;
      if(arrDeck[_loc1_].pass)
      {
         arrDeck[_loc1_].pass = false;
         _loc3_ = new Color(arrDeck[_loc1_]);
         _loc3_.setTransform(objColorNormal);
      }
      arrDeck[_loc1_].type = "deck";
      arrDeck[_loc1_]._x = arrDeck[_loc1_].posX = numDeckX;
      arrDeck[_loc1_]._y = arrDeck[_loc1_].posY = numDeckY;
      _loc4_ = arrDeck[_loc1_];
      _loc2_ = g_fGetRandomValue(_loc5_);
      arrDeck[_loc1_] = arrDeck[_loc2_];
      arrDeck[_loc2_] = _loc4_;
      _loc1_ = _loc1_ + 1;
   }
   if(blnWithBonus)
   {
      fChoicePassCard();
   }
}
function fChoicePassCard()
{
   var _loc1_ = g_fGetRandomValue(arrDeck.length);
   arrDeck[_loc1_].pass = true;
   var _loc2_ = new Color(arrDeck[_loc1_]);
   _loc2_.setTransform(objColorTransform);
}
function fNextDeck()
{
   clearInterval(numNextDeckInterval);
   if(g_blnGameOver || mcAvatar.numDecks == 0)
   {
      return undefined;
   }
   if(!g_blnRestoreGame)
   {
      if(g_blnGameStarted)
      {
         attachMovie("mcNewDeck","mcNewDeck",numMoveDepth - 100);
         mcNewDeck._x = g_numGameWidth / 2;
         mcNewDeck._y = g_numGameHeight / 2;
         sndNewDeck.start();
      }
   }
   arrMove.splice(0);
   arrVanish.splice(0);
   var _loc1_ = 0;
   while(_loc1_ < arrCards.length)
   {
      arrCards[_loc1_]._x = arrCards[_loc1_].posX = numDeckX;
      arrCards[_loc1_]._y = arrCards[_loc1_].posY = numDeckY;
      arrCards[_loc1_].depth = 100 + _loc1_;
      arrCards[_loc1_]._alpha = 100;
      arrCards[_loc1_]._xscale = arrCards[_loc1_]._yscale = 100;
      arrCards[_loc1_]._visible = false;
      _loc1_ = _loc1_ + 1;
   }
   _loc1_ = 0;
   while(_loc1_ < arrColumns.length)
   {
      arrColumns[_loc1_].arrCards.splice(0);
      arrColumns[_loc1_].numScore1 = arrColumns[_loc1_].numScore2 = 0;
      arrColumns[_loc1_].mcTotal.txtTotal.text = "0";
      fSetColumnEnable(arrColumns[_loc1_]);
      arrColumns[_loc1_].gotoAndStop(arrColumns[_loc1_].state);
      _loc1_ = _loc1_ + 1;
   }
   objSelected = null;
   objWasteCard = null;
   mcDeck.gotoAndStop(1);
   fShuffleDeck();
   mcAvatar.numDecks--;
   fWasteCard();
}
function fMoveToColumn(a_Card, a_Column)
{
   a_Card.enable = false;
   a_Column.arrCards.push(a_Card);
   a_Card._x = numWasteX;
   a_Card._y = numWasteY;
   a_Card.posX = a_Column._x;
   a_Card.posY = a_Column._y + 50 + 23 * (a_Column.arrCards.length - 1);
   a_Card.enable = false;
   a_Card.column = a_Column.index;
   var _loc3_ = a_Column.icenum - arrMovingIce.length;
   var _loc1_ = 0;
   while(_loc1_ < arrMovingIce.length)
   {
      ice_mc = arrMovingIce[_loc1_];
      ice_mc.posX = ice_mc._x;
      ice_mc.posY = a_Column._y - _loc3_ * 22 + 63.5;
      ice_mc.step = 0;
      ice_mc.column = a_Column.index;
      arrMove.push(ice_mc);
      a_Column.arrIces.push(ice_mc);
      _loc3_ = _loc3_ + 1;
      _loc1_ = _loc1_ + 1;
   }
   arrMovingIce.splice(0);
   if(!g_blnRestoreGame)
   {
      a_Card.swapDepths(numMoveDepth + a_Card.depth);
      a_Card._visible = true;
      sndCardOnStack.start();
   }
}
function fUpdateColumn(a_Column)
{
   a_Column.counter = 0;
   a_Column.numScore1 = a_Column.numScore2 = 0;
   var _loc4_ = 0;
   var _loc2_ = 0;
   while(_loc2_ < a_Column.arrCards.length)
   {
      a_Column.numScore1 += a_Column.arrIces.length;
      a_Column.numScore2 += a_Column.arrIces.length;
      _loc2_ = _loc2_ + 1;
   }
   if(a_Column.numScore1 < a_Column.numScore2 && a_Column.numScore2 <= 21)
   {
      a_Column.mcTotal.mcScoreSm.txtScore.text = a_Column.numScore1;
      a_Column.mcTotal.mcScoreSm._visible = true;
   }
   else
   {
      a_Column.mcTotal.mcScoreSm._visible = false;
   }
   var _loc3_ = a_Column.arrIces.length;
   if(_loc3_ == 21)
   {
      fCloseStack(a_Column);
      return undefined;
   }
   if(blnBust && _loc3_ > 21)
   {
      numRuns = 0;
      fShowRunsLight();
      fCloseBustStack(a_Column);
      return undefined;
   }
   a_Column.mcTotal.txtTotal.text = String(_loc3_);
   if(_loc3_ < 21 && a_Column.arrCards.length == 20)
   {
      fCloseStack(a_Column);
      return undefined;
   }
   if(a_Column.arrCards.length > 0)
   {
      numRuns = 0;
      fShowRunsLight();
   }
   if(objWasteCard == null)
   {
      fWasteCard();
   }
}
function fCloseStack(a_Column)
{
   sndRight.start();
   numRuns++;
   fShowRunsLight();
   var _loc8_ = false;
   var _loc7_ = false;
   var _loc5_ = a_Column.arrCards.length;
   var _loc2_ = 0;
   var _loc1_;
   while(_loc2_ < _loc5_)
   {
      _loc1_ = a_Column.arrCards[_loc2_];
      if(_loc1_.pass)
      {
         g_fSendStep("<passcard card=\"" + _loc1_.name + "\"/>");
      }
      arrVanish.push(_loc1_);
      _loc2_ = _loc2_ + 1;
   }
   var _loc6_ = a_Column.arrIces.length;
   _loc2_ = 0;
   while(_loc2_ < _loc6_)
   {
      arrVanish.push(a_Column.arrIces[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
   a_Column.arrIces.splice(0);
   a_Column.icenum = 0;
   var _loc4_ = 0;
   if(_loc7_)
   {
      a_Column.strCloseMessage = "blackjack";
      _loc4_ = 250;
   }
   else if(_loc8_)
   {
      a_Column.strCloseMessage = "three7s";
      _loc4_ = 300;
      if(numRuns < 4)
      {
         mcTimer.stopTimer();
         g_blnPlayEnable = false;
         mcSuperBonus.numMaxCnt = 1;
         mcSuperBonus.gotoAndPlay(2);
      }
   }
   else
   {
      a_Column.strCloseMessage = "21points";
      switch(a_Column.arrCards.length)
      {
         case 2:
            _loc4_ = 180;
            a_Column.strCloseMessage = "2cards";
            break;
         case 3:
            _loc4_ = 120;
            break;
         case 4:
            _loc4_ = 140;
            break;
         case 5:
            _loc4_ = 160;
            if(a_Column.numScore1 < 21 && a_Column.numScore2 != 21)
            {
               _loc4_ = 200;
               a_Column.strCloseMessage = "5cards";
            }
      }
   }
   if(_loc4_ > 0)
   {
      fAddScore(_loc4_ * numRuns);
      if(numRuns == 4 && !g_blnRestoreGame)
      {
         mcTimer.stopTimer();
         g_blnPlayEnable = false;
         mcSuperBonus.numMaxCnt = 3;
         mcSuperBonus.gotoAndPlay(2);
         sndSuperBonus.start();
      }
   }
   a_Column.arrCards.splice(0);
   if(!g_blnRestoreGame)
   {
      newCloseMsg(a_Column,a_Column.strCloseMessage,_loc4_ * numRuns);
   }
   a_Column.gotoAndPlay("swallow");
   fSetColumnEnable(a_Column);
   fUpdateColumn(a_Column);
}
function fCloseBustStack(a_Column)
{
   sndWrong.start();
   var _loc1_ = 0;
   while(_loc1_ < a_Column.arrCards.length)
   {
      arrVanish.push(a_Column.arrCards[_loc1_]);
      _loc1_ = _loc1_ + 1;
   }
   a_Column.arrCards.splice(0);
   var _loc3_ = a_Column.arrIces.length;
   _loc1_ = 0;
   while(_loc1_ < _loc3_)
   {
      a_Column.arrIces[_loc1_].removeMovieClip();
      _loc1_ = _loc1_ + 1;
   }
   a_Column.arrIces.splice(0);
   a_Column.icenum = 0;
   if(!g_blnRestoreGame)
   {
      newCloseMsg(a_Column,"busted",-50);
   }
   a_Column.gotoAndPlay("swallow");
   fAddScore(-50);
   fSetColumnEnable(a_Column);
   fUpdateColumn(a_Column);
}
function newCloseMsg(a_stack, a_msg, a_points)
{
   numCloseMsgCnt++;
   attachMovie("mcCloseMsg","mcCloseMsg" + numCloseMsgCnt,50000 + numCloseMsgCnt);
   var newMsg = eval("mcCloseMsg" + numCloseMsgCnt);
   newMsg._x = a_stack._x;
   newMsg._y = a_stack._y;
   newMsg.gotoAndPlay(a_msg);
   newMsg.bonus.txtPoints.text = a_points + "";
}
function fSetColumnEnable(a_Column)
{
   a_Column.available = true;
   a_Column.state = "normal";
}
function fSetColumnDisable(a_Column)
{
   if(blnBust)
   {
      fSetColumnEnable(a_Column);
      a_Column.gotoAndStop(a_Column.state);
   }
   else
   {
      a_Column.available = false;
      a_Column.gotoAndStop("disable");
   }
}
function fSetColumnSelected(a_Column)
{
   if(!a_Column.available)
   {
      return undefined;
   }
   if(objSelected != null)
   {
      if(objSelected == a_Column)
      {
         return undefined;
      }
      objSelected.state = "normal";
      objSelected.gotoAndStop("normal");
   }
   objSelected = a_Column;
   objSelected.state = "selected";
   objSelected.gotoAndStop("selected");
}
function fMovingCards()
{
   if(arrMove.length == 0)
   {
      return undefined;
   }
   var _loc1_ = arrMove.length - 1;
   var _loc2_;
   while(_loc1_ >= 0)
   {
      if(arrMove[_loc1_].step < numStepCnt - 1 && !g_blnRestoreGame)
      {
         arrMove[_loc1_].step++;
         arrMove[_loc1_]._x += (arrMove[_loc1_].posX - arrMove[_loc1_]._x) / (numStepCnt - arrMove[_loc1_].step);
         arrMove[_loc1_]._y += (arrMove[_loc1_].posY - arrMove[_loc1_]._y) / (numStepCnt - arrMove[_loc1_].step);
      }
      else
      {
         arrMove[_loc1_]._x = arrMove[_loc1_].posX;
         arrMove[_loc1_]._y = arrMove[_loc1_].posY;
         arrMove[_loc1_].swapDepths(arrMove[_loc1_].depth);
         arrMove[_loc1_].step = 0;
         _loc2_ = arrMove[_loc1_].column;
         if(_loc2_ >= 0)
         {
            fUpdateColumn(arrColumns[_loc2_]);
         }
         arrMove.splice(_loc1_,1);
      }
      _loc1_ = _loc1_ - 1;
   }
}
function fVanishCards()
{
   if(arrVanish.length == 0)
   {
      return undefined;
   }
   var _loc1_ = arrVanish.length - 1;
   while(_loc1_ >= 0)
   {
      if(arrVanish[_loc1_]._alpha > 16 && !g_blnRestoreGame)
      {
         arrVanish[_loc1_]._xscale = arrVanish[_loc1_]._yscale -= 6;
         arrVanish[_loc1_]._alpha -= 16;
      }
      else
      {
         arrVanish[_loc1_]._visible = false;
         arrVanish[_loc1_]._alpha = 100;
         arrVanish[_loc1_]._xscale = arrVanish[_loc1_]._yscale = 100;
         arrVanish[_loc1_]._x = arrVanish[_loc1_].posX;
         arrVanish[_loc1_]._y = arrVanish[_loc1_].posY;
         arrVanish.splice(_loc1_,1);
      }
      _loc1_ = _loc1_ - 1;
   }
}
function fWasteCard()
{
   if(g_blnGameOver)
   {
      return undefined;
   }
   var _loc2_;
   var _loc1_;
   if(arrDeck.length == 0)
   {
      objWasteCard = null;
      udder_mc.inUdderCurrent.value.text = "";
      numRuns = 0;
      fShowRunsLight();
      if(mcAvatar.numDecks > 0)
      {
         _loc2_ = 0;
         while(_loc2_ < arrColumns.length)
         {
            _loc1_ = 0;
            while(_loc1_ < arrColumns[_loc2_].arrCards.length)
            {
               arrVanish.push(arrColumns[_loc2_].arrCards[_loc1_]);
               _loc1_ = _loc1_ + 1;
            }
            arrColumns[_loc2_].arrCards.splice(0);
            arrColumns[_loc2_].mcTotal.mcScoreSm._visible = false;
            arrColumns[_loc2_].gotoAndPlay("swallow");
            _loc2_ = _loc2_ + 1;
         }
         sndDoor.start();
         arrVanish.push(objWasteCard);
         numNextDeckInterval = setInterval(fNextDeck,1000);
      }
      else
      {
         trace("gameover");
         if(blnGameOver != true)
         {
            fGameOver();
         }
      }
   }
   else
   {
      objWasteCard = arrDeck.pop();
      if(numCardPreview > 0)
      {
         mcCardPreview.card0.removeMovieClip();
      }
      udder_mc.inUdderCurrent.play();
      udder_mc.inUdderCurrent.value._visible = false;
      if(objWasteCard.value > 10)
      {
         udder_mc.inUdderCurrent.value.text = 10;
         objWasteCard.value = 10;
      }
      else
      {
         udder_mc.inUdderCurrent.value.text = objWasteCard.value;
      }
      if(objWasteCard.value == "1")
      {
         udder_mc.inUdderCurrent.value.text = "";
      }
      funkey_mc.gotoAndStop(Math.floor(52 - (arrDeck.length - 1) / 2.27));
      trace(Math.floor(52 - (arrDeck.length - 1) / 2.27));
      objWasteCard.enable = true;
      objWasteCard.posX = numWasteX;
      objWasteCard.posY = numWasteY;
      objWasteCard.swapDepths(objWasteCard.depth);
      strCardsLeft = String(arrDeck.length);
      fShowCardPreview();
      if(blnBust == false)
      {
         _loc2_ = 0;
         while(_loc2_ < arrColumns.length)
         {
            if(arrColumns[_loc2_].numScore1 + objWasteCard.score1 <= 21 || arrColumns[_loc2_].numScore2 + objWasteCard.score2 <= 21)
            {
               fSetColumnEnable(arrColumns[_loc2_]);
               arrColumns[_loc2_].gotoAndStop(arrColumns[_loc2_].state);
            }
            else
            {
               fSetColumnDisable(arrColumns[_loc2_]);
            }
            _loc2_ = _loc2_ + 1;
         }
      }
   }
}
function fReleaseColumn(a_Column)
{
   if(a_Column.counter < 8)
   {
      return undefined;
   }
   if(!g_blnRestoreGame && !g_blnPlayEnable)
   {
      return undefined;
   }
   if(objWasteCard != null && objWasteCard.enable && a_Column.available)
   {
      var nextNumIces = objWasteCard.value;
      _root.trace_txt.text += nextNumIces;
      if(nextNumIces == 1)
      {
         nextNumIces = 21 - a_Column.arrIces.length;
      }
      else if(nextNumIces > 10)
      {
         nextNumIces = 10;
      }
      objWasteCard.value = nextNumIces;
      var cnt = 0;
      while(cnt < nextNumIces)
      {
         a_Column.icenum++;
         var newName = "ice_mc" + a_Column.index + a_Column.icenum + "_" + cnt;
         var newDepth = 3000 * (a_Column.index + 1) + 80 * a_Column.icenum + cnt;
         var rndColor = random(7) + 1;
         var iceOnStage = attachMovie("ice_mc",newName,newDepth);
         iceOnStage._x = a_Column._x - 19;
         iceOnStage._y = 22 - cnt * 22;
         iceOnStage.thisColor = rndColor;
         arrMovingIce.push(iceOnStage);
         cnt++;
      }
      fSetColumnSelected(a_Column);
      if(!g_blnRestoreGame)
      {
         eval("mcPlayButton" + a_Column.index).play();
      }
      mcCardTrack.mcContainer._visible = false;
      var objMovingCard = objWasteCard;
      objWasteCard = null;
      fMoveToColumn(objMovingCard,a_Column);
   }
}
function fAddScore(a_Score)
{
   mcAvatar.changeScore(a_Score);
   finalScore += a_Score;
}
function fSelectColumn(a_index)
{
   if(arrColumns[a_index] == undefined)
   {
      return undefined;
   }
   if(!arrColumns[a_index].available)
   {
      sndWrong.start();
      return undefined;
   }
   fSetColumnSelected(arrColumns[a_index]);
}
function fReleaseWastePile()
{
   if(objWasteCard == null || g_blnGameOver)
   {
      return undefined;
   }
   if(!g_blnRestoreGame && !g_blnPlayEnable)
   {
      return undefined;
   }
   sndThrowAway.start();
   mcCardTrack.mcContainer._visible = false;
   objWasteCard.enable = false;
   objWasteCard.posX = mcWastePile._x;
   objWasteCard.posY = mcWastePile._y;
   objWasteCard._x = numWasteX;
   objWasteCard._y = numWasteY;
   fAddScore(-5);
   if(!g_blnRestoreGame)
   {
      sndCardFlip.start();
      objWasteCard._visible = true;
      g_fSendStep("<wastecard card=\"" + objWasteCard.name + "\" timer=\"" + mcTimer.getTimer() + "\" score=\"" + mcAvatar.getScore() + "\"/>");
   }
   arrMove.push(objWasteCard);
   arrVanish.push(objWasteCard);
   objWasteCard = null;
   numRuns = 0;
   fShowRunsLight();
   fWasteCard();
}
function fEndOfWay()
{
   trace("fEndOfWay");
   if(objWasteCard != null)
   {
      objWasteCard._x = objWasteCard.posX;
      objWasteCard._y = objWasteCard.posY;
      if(!g_blnRestoreGame)
      {
         objWasteCard._visible = true;
      }
   }
   mcCardTrack.gotoAndStop(1);
   mcCardTrack.mcContainer._visible = false;
   mcDeck.gotoAndStop(53 - arrDeck.length);
   funkey_mc.gotoAndStop(Math.floor(53 - arrDeck.length * 1.35 / 3));
}
function fShowCardPreview()
{
   if(numCardPreview == 0)
   {
      return undefined;
   }
   i = 0;
   while(i < numCardPreview)
   {
      eval("mcCardPreview.card" + i).removeMovieClip();
      udder_mc["inUdder" + i].value.text = " ";
      i++;
   }
   var numCnt = arrDeck.length <= numCardPreview ? arrDeck.length : numCardPreview;
   i = 0;
   while(i < numCnt)
   {
      udder_mc["inUdder" + i].play();
      udder_mc["inUdder" + i].value._visible = false;
      if(arrDeck[arrDeck.length - 1 - i].value > 10)
      {
         arrDeck[arrDeck.length - 1 - i].value = 10;
         udder_mc["inUdder" + i].value.text = 10;
      }
      else
      {
         udder_mc["inUdder" + i].value.text = arrDeck[arrDeck.length - 1 - i].value;
      }
      if(udder_mc["inUdder" + i].value.text == "1")
      {
         udder_mc["inUdder" + i].value.text = "";
      }
      i++;
   }
}
function fShowRunsLight()
{
   var i = 0;
   while(i < 4)
   {
      if(i <= numRuns)
      {
         eval("mcRunLight" + i).gotoAndStop("on");
      }
      else
      {
         eval("mcRunLight" + i).gotoAndStop("off");
      }
      i++;
   }
}
function fGameOver()
{
   blnGameOver = true;
   CLogger.trace("Berger game over");
   mcTimer.stopTimer();
   fAddScore(mcTimer.numRemainder);
   gotoAndStop("gameOverFrame");
   if(finalScore < 0)
   {
      finalScore = 0;
   }
   _parent.gameOver(Math.floor(finalScore));
}
function removeClips()
{
   var i = 0;
   while(i < arrCards.length)
   {
      arrCards[i].removeMovieClip();
      i++;
   }
   arrCards.splice(0);
   var i = 0;
   while(i < arrColumns.length)
   {
      eval("mcPlayButton" + i).removeMovieClip();
      eval("mcStack" + i).removeMovieClip();
      i++;
   }
   arrColumns.splice(0);
   objWasteCard.removeMovieClip();
   objWasteCard = null;
   mcHelp.removeMovieClip();
   mcSuperBonus.removeMovieClip();
   i = 0;
   while(i < numCardPreview)
   {
      eval("mcCardPreview.card" + i).removeMovieClip();
      i++;
   }
   mcTimer.stopTimer();
}
function g_fGetRandomValue(a_numMaxValue)
{
   g_numRandomSeed = g_numRandomSeed * g_A % 2147352576;
   var _loc1_ = Math.floor(g_numRandomSeed * a_numMaxValue / g_C) % a_numMaxValue;
   return _loc1_;
}
function gamePause($bln)
{
   CLogger.trace("Berger " + mcTimer.stopTimer);
   if($bln)
   {
      mcTimer.stopTimer();
   }
   else
   {
      mcTimer.startTimer();
   }
}
_quality = "BEST";
var numCardHeight = 124;
var numCardWidth = 78;
var numColumnX = 85;
var numColumnY = 350;
var numColumnXShift = numCardWidth + 52;
var numDeckX = mcDeck._x;
var numDeckY = mcDeck._y;
var numWasteX = 288;
var numWasteY = mcWastePile._y - 200;
var arrSuit = new Array("c","d","h","s","c","d","h","s","c","d","h","s");
var arrCards = new Array();
var arrDeck = new Array();
var arrColumns = new Array();
var arrMove = new Array();
var arrVanish = new Array();
var arrMovingIce = new Array();
var objWasteCard = new Object();
var objSelected = new Object();
var numStepCnt = 8;
var numMoveDepth = 5000;
var numColumnCount = 4;
var numCloseMsgCnt = 0;
var strCardsLeft = "";
var numCardPreview = 3;
var blnShowTotals = true;
var blnBust = true;
var blnWithBonus = false;
var numNextDeckInterval;
var numRuns = 0;
var objColorTransform = new Object({ra:"100",rb:"0",ga:"100",gb:"0",ba:"100",bb:"255",aa:"100",ab:"100"});
var objColorNormal = new Object({ra:"100",rb:"0",ga:"100",gb:"0",ba:"100",bb:"0",aa:"100",ab:"0"});
this.onEnterFrame = function()
{
   fMovingCards();
   fVanishCards();
};
kbdListener = new Object();
kbdListener.onKeyUp = function()
{
   if(!g_blnPlayEnable || !g_objUser.blnActive || g_blnGameOver)
   {
      return undefined;
   }
   switch(Key.getCode())
   {
      case 97:
         if(arrColumns[0].available)
         {
            fSelectColumn(0);
            fReleaseColumn(objSelected);
         }
         else
         {
            sndWrong.start();
         }
         break;
      case 49:
         if(arrColumns[0].available)
         {
            fSelectColumn(0);
            fReleaseColumn(objSelected);
         }
         else
         {
            sndWrong.start();
         }
         break;
      case 98:
         if(arrColumns[1].available)
         {
            fSelectColumn(1);
            fReleaseColumn(objSelected);
         }
         else
         {
            sndWrong.start();
         }
         break;
      case 50:
         if(arrColumns[1].available)
         {
            fSelectColumn(1);
            fReleaseColumn(objSelected);
         }
         else
         {
            sndWrong.start();
         }
         break;
      case 99:
         if(arrColumns[2].available)
         {
            fSelectColumn(2);
            fReleaseColumn(objSelected);
         }
         else
         {
            sndWrong.start();
         }
         break;
      case 51:
         if(arrColumns[2].available)
         {
            fSelectColumn(2);
            fReleaseColumn(objSelected);
         }
         else
         {
            sndWrong.start();
         }
         break;
      case 100:
         if(arrColumns[3].available)
         {
            fSelectColumn(3);
            fReleaseColumn(objSelected);
         }
         else
         {
            sndWrong.start();
         }
         break;
      case 52:
         if(arrColumns[3].available)
         {
            fSelectColumn(3);
            fReleaseColumn(objSelected);
         }
         else
         {
            sndWrong.start();
         }
         break;
      case 101:
         fReleaseWastePile();
         break;
      case 53:
         fReleaseWastePile();
         break;
      case 37:
         fSelectColumn(objSelected.index - 1);
         break;
      case 39:
         fSelectColumn(objSelected.index + 1);
         break;
      case 40:
         fReleaseColumn(objSelected);
         break;
      case 38:
         fReleaseWastePile();
      default:
         return;
   }
};
Key.addListener(kbdListener);
var g_A = 3423313;
var g_C = 2435;
