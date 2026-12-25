function g_fInitUser()
{
   g_objUser.numUserId = 0;
   g_objUser.strUserName = "";
   g_objUser.blnActive = false;
   g_objUser.numChairId = 0;
   g_objUser.numAvatarId = 0;
   g_objUser.blnTurn = false;
   g_objUser.blnInititator = false;
   g_objPlayer1.numUserId = 0;
   g_objPlayer1.strUserName = "";
   g_objPlayer1.numChairId = 0;
   g_objPlayer1.numAvatarId = 0;
   g_objPlayer1.blnTurn = false;
   g_objPlayer2.numUserId = 0;
   g_objPlayer2.strUserName = "";
   g_objPlayer2.numChairId = 0;
   g_objPlayer2.numAvatarId = 0;
   g_objPlayer2.blnTurn = false;
}
function g_fGameInitialized()
{
   g_blnInitialized = true;
}
function g_fGetFlashVersion()
{
   var _loc1_ = getVersion().toUpperCase();
   return parseInt(_loc1_.substr(4,_loc1_.length));
}
function g_fGetRandomValue(a_numMaxValue)
{
   g_numRandomSeed = g_numRandomSeed * g_A % 2147352576;
   var _loc1_ = Math.floor(g_numRandomSeed * a_numMaxValue / g_C) % a_numMaxValue;
   return _loc1_;
}
function g_fSetGameSize(a_numWidth, a_numHeight)
{
   g_numGameWidth = a_numWidth;
   g_numGameHeight = a_numHeight;
}
function g_fSetGameBackgroundColor(a_strColor)
{
   var _loc1_ = a_strColor.substr(4,2) + a_strColor.substr(2,2) + a_strColor.substr(0,2);
   g_numBackColor = parseInt(_loc1_,16);
}
function g_fSetGameMode(a_strMode)
{
   var _loc1_ = a_strMode.toLowerCase();
   if(_loc1_ == "single" || _loc1_ == "multi")
   {
      g_strGameMode = _loc1_;
   }
}
function g_fGetGameMode()
{
   return g_strGameMode;
}
function g_fSetDebug(a_flag)
{
   if(typeof a_flag == "boolean")
   {
      g_blnDebug = a_flag;
   }
   var _loc2_;
   if(g_blnDebug)
   {
      _global.g_lcDebug = new LocalConnection();
      g_lcDebug.fCheckLocalConnection = function()
      {
         g_lcDebug.send("stend","fCheckLocalConnection",g_numConnId);
      };
      g_lcDebug.fRecevePacketFromStend = function(a_strPacket, a_numId)
      {
         strXMLReceive = a_strPacket;
      };
      g_lcDebug.fSetConnectionId = function(a_numId)
      {
         var _loc1_;
         if(g_numConnId == -1)
         {
            g_numConnId = a_numId;
            g_lcDebug.close();
            _loc1_ = g_lcDebug.connect("game" + g_numConnId);
            g_lvlScoreBoard.numConnId = g_numConnId;
         }
      };
      _loc2_ = g_lcDebug.connect("game");
   }
   else
   {
      delete _global.g_lcDebug;
   }
}
function g_fGetDebug()
{
   return g_blnDebug;
}
function g_fCenter(a_clip)
{
   a_clip.mcBack._xscale = 100 * g_numGameWidth / 680;
   a_clip.mcBack._yscale = 100 * g_numGameHeight / 430;
   a_clip._x = g_numGameWidth / 2;
   a_clip._y = g_numGameHeight / 2;
}
function g_fSearchInArray(a_array, a_element)
{
   var _loc1_ = 0;
   while(_loc1_ < a_array.length)
   {
      if(a_array[_loc1_] == a_element)
      {
         return _loc1_;
      }
      _loc1_ = _loc1_ + 1;
   }
   return -1;
}
function g_fLoadScoreBoard()
{
   loadMovieNum("scoreboard.swf",g_numScoreBoardLevel);
   g_numLoadInterval = setInterval(g_fCheckScoreboardLoaded,20);
}
function g_fCheckScoreboardLoaded()
{
   if(eval("_level" + g_numScoreBoardLevel).blnLoaded)
   {
      g_lvlScoreBoard = eval("_level" + g_numScoreBoardLevel);
      clearInterval(g_numLoadInterval);
      g_fHideScoreBoard();
      g_lvlScoreBoard._x = (g_numGameWidth - g_lvlScoreBoard.numWidth) / 2;
      g_lvlScoreBoard._y = (g_numGameHeight - g_lvlScoreBoard.numHeight) / 2;
      g_lvlScoreBoard.objUser = g_objUser;
      if(g_blnDebug)
      {
         g_lvlScoreBoard.numConnId = g_numConnId;
         g_lvlScoreBoard.fSetDebug(g_blnDebug);
      }
      g_lvlScoreBoard.watch("strXMLToSend",g_fXMLFromScoreBoard);
      g_fStartGameStepExecute();
   }
}
function g_fXMLFromScoreBoard(prop, oldval, newval)
{
   var _loc1_;
   if(newval != "")
   {
      _loc1_ = new XML();
      _loc1_.parseXML(newval);
      if(_loc1_.status == 0)
      {
         g_fSendToCSA(newval);
      }
   }
   return newval;
}
function g_fShowScoreBoard()
{
   if(mcScoreboardBack == undefined)
   {
      attachMovie("mcScoreboardBack","mcScoreboardBack",g_numMsgDepth + 100);
      g_fCenter(mcScoreboardBack);
   }
   g_lvlScoreBoard._visible = true;
   g_lvlScoreBoard.fSetGameType(g_strGameType);
   g_lvlScoreBoard.fShow();
}
function g_fHideScoreBoard()
{
   if(mcScoreboardBack != undefined)
   {
      mcScoreboardBack.removeMovieClip();
   }
   g_lvlScoreBoard._visible = false;
}
function g_fXMLGameInitialize(a_xmlPacket)
{
   if(g_blnInitialized)
   {
      return undefined;
   }
   g_objUser.numUserId = Number(a_xmlPacket.attributes.userid);
   g_objUser.numChairId = Number(a_xmlPacket.attributes.chairid);
   g_objUser.numAvatarId = Number(a_xmlPacket.attributes.avatarid);
   g_objUser.strUserName = String(a_xmlPacket.attributes.username);
   gotoAndStop("initialize");
}
function g_fXMLStandAlone(a_xmlPacket)
{
   g_blnPracticeGame = true;
   g_objUser.blnActive = true;
   if(mcAvatar != undefined)
   {
      if(g_objUser.numAvatarId > 0 && g_fGetFlashVersion() > 5)
      {
         mcAvatar.loadAvatar(g_objUser.numAvatarId + ".jpg");
      }
   }
   u_fInitPracticeGame();
   var _loc1_;
   if(a_xmlPacket.attributes.practiceoptions == undefined || Number(a_xmlPacket.attributes.practiceoptions) == 0)
   {
      u_fInitGame();
      gotoAndStop("syncronize");
      play();
   }
   else
   {
      _loc1_ = g_objSAOptions.getOptions();
      if(_loc1_.childNodes.length == 0)
      {
         u_fInitGame();
         gotoAndStop("syncronize");
         play();
      }
      else
      {
         g_fSendToCSA(_loc1_.toString());
      }
   }
}
function g_fXMLPracticeOptions(a_xmlPacket)
{
   var _loc1_ = 0;
   var _loc2_;
   var _loc4_;
   var _loc3_;
   var _loc6_;
   while(_loc1_ < a_xmlPacket.childNodes.length)
   {
      if(a_xmlPacket.childNodes[_loc1_].nodeName.toLowerCase() == "item")
      {
         _loc2_ = a_xmlPacket.childNodes[_loc1_];
         _loc4_ = _loc2_.attributes.name.toLowerCase();
         _loc3_ = _loc2_.attributes.value;
         _loc6_ = axmlItem.attributes.modifier;
         switch(_loc4_)
         {
            case "time limit":
               g_numGameTime = Number(_loc3_) * 60;
               mcTimer.setTimer(g_numGameTime);
               break;
            case "game number":
               if(_loc6_ == "normal")
               {
                  g_numRandomSeed = Number(_loc3_);
               }
               else
               {
                  g_numRandomSeed = Math.floor(Math.random() * g_numMAXRandomSeed) + 1;
               }
               break;
            default:
               u_fXMLPracticeOptions(_loc2_);
         }
      }
      _loc1_ = _loc1_ + 1;
   }
   u_fInitGame();
   gotoAndStop("syncronize");
   play();
}
function g_fXMLGameResign(a_xmlPacket)
{
   if(a_xmlPacket.attributes.message != undefined)
   {
      g_fShowMessage(a_xmlPacket.attributes.message);
   }
   if(g_objUser.blnActive == false)
   {
      g_fGameFinished();
   }
   else if(g_lvlScoreBoard._visible == false && !g_blnGameOver)
   {
      g_fClickResign();
   }
}
function g_fXMLGameStop(a_xmlPacket)
{
   g_fShowMessage(a_xmlPacket.attributes.message);
   mcTimer.stopTimer();
   g_blnPlayEnable = false;
}
function g_fXMLGameRestore(a_xmlPacket)
{
   g_fShowMessage(a_xmlPacket.attributes.message);
   mcTimer.startTimer();
   g_blnPlayEnable = true;
}
function g_fXMLGameFinished()
{
   mcTimer.stopTimer();
   g_blnPlayEnable = false;
   g_blnGameOver = true;
   if(!g_lvlScoreBoard.blnAnswered)
   {
      gamefinishInt = setInterval(g_fGameFinished,10000);
   }
   else
   {
      g_fGameFinished();
   }
}
function g_fXMLStartGameSituation(a_xmlPacket)
{
   g_strGameType = String(a_xmlPacket.attributes.gametype);
   var _loc4_ = new XML();
   var _loc2_ = 0;
   var _loc1_;
   while(_loc2_ < a_xmlPacket.childNodes.length)
   {
      switch(a_xmlPacket.childNodes[_loc2_].nodeName.toLowerCase())
      {
         case "gameinfo":
            _loc4_ = a_xmlPacket.childNodes[_loc2_];
            break;
         case "gamers":
            _loc1_ = 0;
            while(_loc1_ < a_xmlPacket.childNodes[_loc2_].childNodes.length)
            {
               if(a_xmlPacket.childNodes[_loc2_].childNodes[_loc1_].nodeName.toLowerCase() == "gamer")
               {
                  g_fXMLGamer(a_xmlPacket.childNodes[_loc2_].childNodes[_loc1_],_loc1_ + 1);
               }
               _loc1_ = _loc1_ + 1;
            }
      }
      _loc2_ = _loc2_ + 1;
   }
   u_fXMLGameInfo(_loc4_);
}
function g_fStartGameStepExecute()
{
   g_blnStepExecute = true;
}
function g_fStopGameStepExecute()
{
   g_blnStepExecute = false;
}
function g_fXMLAgmStep(a_xmlPacket)
{
   if(a_xmlPacket.childNodes.length == 0)
   {
      return undefined;
   }
   var _loc1_ = 0;
   while(_loc1_ < a_xmlPacket.childNodes.length)
   {
      g_arrGameSteps.push(a_xmlPacket.childNodes[_loc1_]);
      _loc1_ = _loc1_ + 1;
   }
}
function g_fXMLException(a_xmlPacket)
{
   g_blnPlayEnable = false;
   g_fStopGameStepExecute();
   mcTimer.stopTimer();
   if(mcError == undefined)
   {
      attachMovie("mcError","mcError",g_numMsgDepth + 100);
   }
   g_fCenter(mcError);
   g_fHideScoreBoard();
}
function g_fXMLAllAreReadyToGo(a_xmlPacket)
{
   if(!g_blnRestoreGame && !g_blnAllReady)
   {
      g_blnAllReady = true;
      gotoAndStop("startGame");
      play();
   }
}
function g_fXMLChairTimerReminder(a_xmlPacket)
{
   return undefined;
}
function g_fXMLScoreBoard(a_xmlPacket)
{
   mcTimer.stopTimer();
   g_blnPlayEnable = false;
   var _loc1_ = Number(g_strGameType.substr(1,1));
   if(_loc1_ == 0 || _loc1_ == 1 || _loc1_ == 4)
   {
      g_lvlScoreBoard.numDisconnectStartAt = Math.floor(getTimer() / 1000) - g_numDisconnectStartAt;
      g_lvlScoreBoard.numDisconnectTimer = g_numDisconnectTimer <= 0 ? 600 : g_numDisconnectTimer;
      g_lvlScoreBoard.strXMLReceive = a_xmlPacket.toString();
      g_fShowScoreBoard();
   }
   else
   {
      g_fShowGameOverMessage();
   }
}
function g_fXMLTimerState(a_xmlPacket)
{
   if((g_blnRestoreGame || g_blnDebug) && Number(a_xmlPacket.attributes.userid) == g_objUser.numUserId)
   {
      mcTimer.setTimer(Number(a_xmlPacket.attributes.timer));
   }
}
function g_fExecuteGameStep()
{
   if(g_arrGameSteps.length == 0)
   {
      return undefined;
   }
   var xmlNextStep = g_arrGameSteps.shift();
   var strPacketsName = xmlNextStep.nodeName.toLowerCase();
   var strFuncPrefix = "g_";
   if(g_fSearchInArray(g_arrStdStepPackets,strPacketsName) == -1)
   {
      strFuncPrefix = "u_";
   }
   var theFunction = eval(strFuncPrefix + "fXML" + strPacketsName);
   var arrParams = new Array();
   arrParams.push(xmlNextStep);
   theFunction.apply(null,arrParams);
}
function g_fGameOver(winner, showbuttons)
{
   trace("<< g_fGameOver called");
   if(g_blnGameOver)
   {
      return undefined;
   }
   fRemoveAllTiles();
   g_blnGameStarted = false;
   mcTimer.stopTimer();
   arrRemoving = new Array();
   mcHint.removeMovieClip();
   mcMessage.removeMovieClip();
   mcAvatar1.removeMovieClip();
   mcAvatar2.removeMovieClip();
   g_blnPlayEnable = false;
   g_blnGameOver = true;
}
function g_fShowGameOverMessage(winner, showbuttons)
{
   cGamePlugin.gameOver(cGamePlugin.numUserScore,cGamePlugin.numOpponentScore,winner);
   if(mcGameOver == undefined)
   {
      attachMovie("mcGameOver","mcGameOver",g_numMsgDepth);
      g_fCenter(mcGameOver);
   }
   mcGameOver.mcMessage.text = "GAME OVER!";
   if(winner == "0")
   {
      mcGameOver.txtMessage.text = "GAME OVER\nYOU WIN!";
   }
   if(winner == "1")
   {
      mcGameOver.txtMessage.text = "GAME OVER\nYOU LOSE!";
   }
   if(winner == "2")
   {
      mcGameOver.txtMessage.text = "DRAW";
   }
   if(winner == "3")
   {
      mcGameOver.txtMessage.text = "YOU WIN!\nYOUR OPPONENT HAS RESIGN";
   }
   if(winner == "4")
   {
      mcGameOver.txtMessage.text = "YOU WIN!\nYOUR OPPONENT HAS LEFT GAME";
   }
   mcGameOver.txtMessage._y = (- mcGameOver.txtMessage.textHeight) / 2;
   if(showbuttons == "1")
   {
      mcGameOver.playAgainBtn._visible = true;
      mcGameOver.playAgainBtn.onRelease = mx.utils.Delegate.create(this,clickOnPlayAgain);
      fCreateTiles();
      fInitAllTiles();
      fInitSetArray();
   }
   else
   {
      mcGameOver.playAgainBtn._visible = false;
      mcGameOver.exit._x -= 50;
   }
   mcGameOver.exit.onRelease = mx.utils.Delegate.create(cGamePlugin,cGamePlugin.CloseModule);
   mcGameOver._visible = !mcMessage._visible;
}
function clickOnPlayAgain()
{
   cGamePlugin.sendXML("<pa bid=\"" + cGamePlugin._nBoardId + "\">");
   mcGameOver.playAgainBtn.onRelease = null;
}
function g_fClickResign()
{
   if(g_blnGameOver || !g_blnGameStarted)
   {
      return undefined;
   }
   sndClick.start();
   cGamePlugin.clickResign();
}
function g_fClickResignYes()
{
   sndClick.start();
   mcTimer.stopTimer();
   cGamePlugin.clickResignYes();
}
function g_fClickResignNo()
{
   cGamePlugin.clickResignNo();
}
function g_fClickStopWatchingYes()
{
   sndClick.start();
   g_blnPlayEnable = false;
   g_blnGameOver = true;
   g_fGameFinished();
}
function g_fClickStopWatchingNo()
{
}
function g_fSetSoundOn()
{
   g_sndGlobalSound.setVolume(100);
   sndClick.start();
}
function g_fSetSoundOff()
{
   sndClick.start();
   g_sndGlobalSound.setVolume(0);
}
function g_fClickOptionsBtn()
{
   sndClick.start();
   if(mcOptions == undefined)
   {
      attachMovie("mcOptions","mcOptions",g_numMsgDepth);
      g_fCenter(mcOptions);
   }
}
function g_fClickHelpBtn()
{
   sndClick.start();
   _parent.showHelp();
   if(mcHelpWin == undefined)
   {
   }
}
function g_fStr2Bln(a_str)
{
   var _loc1_ = a_str.toLowerCase();
   if(_loc1_ == "true" || _loc1_ == "t" || _loc1_ == "1")
   {
      return true;
   }
   return false;
}
function g_fGameFinished()
{
   clearInterval(readyForReceiveInt);
   clearInterval(gamefinishInt);
   g_fSendToCSA(g_arrStdAnswersToCSA.gamefinished);
}
function g_fXMLSetTurn(a_xmlPacket)
{
   var _loc1_ = Number(a_xmlPacket.attributes.turnuserid);
   g_objPlayer1.blnTurn = false;
   g_objPlayer2.blnTurn = false;
   if(g_objPlayer1.numUserId == _loc1_)
   {
      g_objPlayer1.blnTurn = true;
      mcTimer = mcTimer1;
      mcAvatar = mcAvatar1;
   }
   else if(g_objPlayer2.numUserId == _loc1_)
   {
      g_objPlayer2.blnTurn = true;
      mcTimer = mcTimer2;
      mcAvatar = mcAvatar2;
   }
   if(g_objUser.blnTurn)
   {
      mcOfferDrawBtn.gotoAndStop("enable");
   }
   else
   {
      mcOfferDrawBtn.gotoAndStop("disable");
   }
   u_fSetTurn(a_xmlPacket);
}
function g_fXMLAllowToPlay(a_xmlPacket)
{
   if(g_fGetGameMode() == "multi" && Number(a_xmlPacket.attributes.userid) != g_objUser.numUserId)
   {
      g_fHideScoreBoard();
      if(!g_blnRestoreGame)
      {
         g_blnPlayEnable = g_objUser.blnActive;
         if(g_objUser.blnActive)
         {
            g_fSendPlayersTimer();
         }
         mcTimer.startTimer();
      }
   }
}
function g_fXMLPlayersTimer(a_xmlPacket)
{
   var _loc3_ = Number(a_xmlPacket.attributes.userid);
   var _loc1_ = Number(a_xmlPacket.attributes.turnuserid);
   var _loc2_ = Number(a_xmlPacket.attributes.timer);
   if(g_blnRestoreGame || _loc3_ != g_objUser.numUserId)
   {
      if(g_objPlayer1.blnTurn && g_objPlayer1.numUserId == _loc1_ || g_objPlayer2.blnTurn && g_objPlayer2.numUserId == _loc1_)
      {
         mcTimer.setTimer(_loc2_);
      }
   }
}
function g_fClickOfferDrawBtn()
{
   sndClick.start();
   if(!g_objUser.blnTurn)
   {
      return undefined;
   }
   cGamePlugin.clickOfferDrawBtn();
}
function g_fClickOfferDrawYes()
{
   sndClick.start();
   g_blnPlayEnable = false;
   cGamePlugin.clickOfferDrawYes();
}
function g_fClickOfferDrawNo()
{
   cGamePlugin.clickOfferDrawNo();
}
function g_fClickOfferDrawAnswerYes()
{
   sndClick.start();
   g_blnPlayEnable = false;
   cGamePlugin.clickOfferDrawAnswerYes();
}
function g_fClickOfferDrawAnswerNo()
{
   sndClick.start();
   cGamePlugin.clickOfferDrawAnswerNo();
}
function g_fSendPlayersTimer()
{
   var _loc1_;
   if(g_blnPlayEnable && !g_blnGameOver)
   {
      _loc1_ = 0;
      if(g_objPlayer1.blnTurn)
      {
         _loc1_ = g_objPlayer1.numUserId;
      }
      else if(g_objPlayer2.blnTurn)
      {
         _loc1_ = g_objPlayer2.numUserId;
      }
      g_fSendStep("<playerstimer timer=\"" + mcTimer.getTimer() + "\" turnuserid=\"" + _loc1_ + "\"/>");
   }
}
function recreatePole()
{
   trace("-----------");
   fCreateTiles();
   fInitAllTiles();
   fInitSetArray();
   parsePoleString();
   fChangeLayout();
   trace("-----------");
}
function removeAllClips()
{
   fRemoveAllTiles();
   mcAvatar1.removeMovieClip();
   mcAvatar2.removeMovieClip();
   mcTopBarBack.removeMovieClip();
   mcHint.removeMovieClip();
   scrMessageStart.removeMovieClip();
   rp.removeMovieClip();
}
function reinit()
{
   fHideAllTiles();
   fRemoveAllTiles();
   mcAvatar1.removeMovieClip();
   mcAvatar2.removeMovieClip();
   mcTopBarBack.removeMovieClip();
   mcHint.removeMovieClip();
   scrMessageStart.removeMovieClip();
   mcMessage.removeMovieClip();
   mcAlertWindow.removeMovieClip();
   _global.setTimeout(gotoReinit,500);
}
function gotoReinit()
{
   ROOT.gotoAndPlay("initialize");
}
function recievePoleString()
{
   var _loc13_ = cGamePlugin.xmlTemp;
   fInitSetArray();
   var _loc14_ = 0;
   var _loc11_ = _loc13_.attributes.s.toUpperCase();
   CLogger.trace("=======" + cGamePlugin.xmlTemp);
   var _loc12_ = Math.floor(_loc11_.length / 5);
   CLogger.trace("numCnt  " + _loc12_);
   var _loc4_ = 0;
   var _loc2_;
   var _loc7_;
   var _loc6_;
   var _loc9_;
   var _loc10_;
   var _loc8_;
   var _loc3_;
   while(_loc4_ < _loc12_)
   {
      _loc2_ = _loc11_.substr(_loc4_ * 5,5);
      _loc7_ = _loc2_.charCodeAt(0) - 65;
      _loc6_ = _loc2_.charCodeAt(1) - 65;
      _loc9_ = _loc2_.charCodeAt(2) - 65;
      _loc10_ = _loc2_.charCodeAt(3) - 65;
      _loc8_ = _loc2_.charCodeAt(4) - 65;
      _loc3_ = findInTilesArray(_aSuitArray[Number(_loc10_)],Number(_loc8_));
      arrDeck[_loc3_].arrSet[0].x = _loc7_;
      arrDeck[_loc3_].arrSet[0].y = _loc6_;
      arrDeck[_loc3_].numLayer = _loc9_ + 1;
      arrSet[_loc7_][_loc6_].push(arrDeck[_loc3_]);
      _loc4_ = _loc4_ + 1;
   }
   if(!mahjongg.isInGame)
   {
   }
   if(this.g_blnGameStarted)
   {
      fChangeLayout();
   }
   var _loc5_ = 0;
   while(_loc5_ < this.arrDeck.length)
   {
      arrDeck[_loc5_].used = false;
      _loc5_ = _loc5_ + 1;
   }
   if(!mahjongg.isInGame)
   {
      cGamePlugin.sendReadyToGame();
   }
}
function parsePoleString()
{
   var _loc11_ = cGamePlugin.xmlTemp;
   var _loc12_ = 0;
   var _loc9_ = _loc11_.attributes.s.toUpperCase();
   if(mahjongg.isSingle)
   {
      _loc9_ = mahjongg.strPole;
   }
   var _loc10_ = Math.floor(_loc9_.length / 5);
   var _loc3_ = 0;
   var _loc1_;
   var _loc5_;
   var _loc4_;
   var _loc7_;
   var _loc8_;
   var _loc6_;
   var _loc2_;
   while(_loc3_ < _loc10_)
   {
      _loc1_ = _loc9_.substr(_loc3_ * 5,5);
      _loc5_ = _loc1_.charCodeAt(0) - 65;
      _loc4_ = _loc1_.charCodeAt(1) - 65;
      _loc7_ = _loc1_.charCodeAt(2) - 65;
      _loc8_ = _loc1_.charCodeAt(3) - 65;
      _loc6_ = _loc1_.charCodeAt(4) - 65;
      _loc2_ = findInTilesArray(_aSuitArray[Number(_loc8_)],Number(_loc6_));
      arrDeck[_loc2_].arrSet[0].x = _loc5_;
      arrDeck[_loc2_].arrSet[0].y = _loc4_;
      arrDeck[_loc2_].numLayer = _loc7_ + 1;
      arrSet[_loc5_][_loc4_].push(arrDeck[_loc2_]);
      _loc3_ = _loc3_ + 1;
   }
}
function findInTilesArray(suit, value)
{
   var _loc1_ = 0;
   while(_loc1_ < arrDeck.length)
   {
      if(arrDeck[_loc1_].suit == suit && arrDeck[_loc1_].value == value && !arrDeck[_loc1_].used)
      {
         arrDeck[_loc1_].used = true;
         return _loc1_;
      }
      _loc1_ = _loc1_ + 1;
   }
   trace("return nothing::" + suit + "--" + value);
}
function u_fXMLGameInfo(a_xmlPacket)
{
   for(var attribute in a_xmlPacket.attributes)
   {
      this[attribute] = a_xmlPacket.attributes[attribute];
   }
   if(Boolean(initiator))
   {
      g_objUser.blnInitiator = true;
      numFirstTurnUserId = g_objUser.numUserId;
      switch(firstturn.toLowerCase())
      {
         case "initiator":
            break;
         case "challenger":
            if(g_objUser.numUserId == g_objPlayer1.numUserId)
            {
               numFirstTurnUserId = g_objPlayer2.numUserId;
            }
            else if(g_objUser.numUserId == g_objPlayer2.numUserId)
            {
               numFirstTurnUserId = g_objPlayer1.numUserId;
            }
            break;
         case "random":
            var numRandom = Math.floor(Math.random() * 2) + 1;
            numFirstTurnUserId = eval("g_objPlayer" + numRandom).numUserId;
      }
   }
   switch(pointsystem.toLowerCase())
   {
      case "classic":
         numPointSystem = 1;
         break;
      case "modern":
         numPointSystem = 2;
         break;
      case "progressive":
         numPointSystem = 3;
   }
   strSet = tilesetup_value;
   strSetupName = tilesetup;
   g_numRandomSeed = randomseed;
   var numSeconds = 60 * Number(timer.substr(3,2)) + Number(timer.substr(6,2));
   mcAvatar1.mcTimer.setTimer(numSeconds);
   mcAvatar2.mcTimer.setTimer(numSeconds);
   g_objPlayer1.numTurnTime = numSeconds;
   g_objPlayer2.numTurnTime = numSeconds;
   mcAvatar1.numLives = 3;
   mcAvatar2.numLives = 3;
   mcAvatar1.mcLives.gotoAndStop(3);
   mcAvatar2.mcLives.gotoAndStop(3);
}
function u_fXMLRemoveTiles(a_XMLPacket)
{
   g_blnStepExecute = false;
   var numUserId = Number(a_XMLPacket.attributes.userid);
   var numTimer = Number(a_XMLPacket.attributes.timer);
   if(g_blnRestoreGame || numUserId != g_objUser.numUserId)
   {
      var strTileName1 = String(a_XMLPacket.attributes.tile1);
      var strTileName2 = String(a_XMLPacket.attributes.tile2);
      if(eval(strTileName1) != undefined && eval(strTileName1).removing == false)
      {
         if(objFirstSelected != null)
         {
            fShowTileSelected(objFirstSelected,false);
            objFirstSelected = null;
         }
         fSelectTile(eval(strTileName1),numUserId);
         if(strTileName2 != "")
         {
            fSelectTile(eval(strTileName2),numUserId);
         }
         if(g_blnRestoreGame)
         {
            mcTimer.setTimer(numTimer);
         }
      }
   }
   g_blnStepExecute = true;
}
function u_fXMLLostLife(a_XMLPacket)
{
   g_blnStepExecute = false;
   var _loc1_ = Number(a_XMLPacket.attributes.userid);
   if(g_blnRestoreGame || _loc1_ != g_objUser.numUserId)
   {
      if(_loc1_ == g_objPlayer1.numUserId)
      {
         mcAvatar1.numLives--;
         mcAvatar1.mcLives.gotoAndStop(mcAvatar1.numLives);
         g_objPlayer1.blnLostLife = true;
      }
      else if(_loc1_ == g_objPlayer2.numUserId)
      {
         mcAvatar2.numLives--;
         mcAvatar2.mcLives.gotoAndStop(mcAvatar2.numLives);
         g_objPlayer2.blnLostLife = true;
      }
      if(!g_blnRestoreGame)
      {
         sndLoseLife.start();
      }
   }
   g_blnStepExecute = true;
}
function u_fXMLHideTiles(a_XMLPacket)
{
   g_blnStepExecute = false;
   this.onEnterFrame = function()
   {
      fRemovingTiles();
      fRemoveNextTile();
      fRemoveNextTile();
   };
   g_blnStepExecute = true;
}
function fPlayerLostTurn()
{
   if(!g_objUser.blnTurn)
   {
      return undefined;
   }
   g_objUser.blnTurn = false;
   if(mcAvatar.numRemovePairs == 0)
   {
      mcAvatar.numLives--;
      mcAvatar.mcLives.gotoAndStop(mcAvatar.numLives);
      g_objUser.blnLostLife = true;
      g_fSendStep("<lostlife />");
      sndLoseLife.start();
      if(mcAvatar.numLives <= 0)
      {
         fGameOver("Out of lives! Game Over");
         return undefined;
      }
   }
   var _loc1_ = g_objUser.numUserId != g_objPlayer1.numUserId ? g_objPlayer1.numUserId : g_objPlayer2.numUserId;
   g_fSendStep("<setturn turnuserid=\"" + _loc1_ + "\" />");
}
function fInitSetArray()
{
   trace("<<< fInitSetArray " + arrTiles.length);
   arrSet = new Array();
   var _loc2_ = 0;
   var _loc1_;
   while(_loc2_ < 15)
   {
      arrSet[_loc2_] = new Array(8);
      _loc1_ = 0;
      while(_loc1_ < 8)
      {
         arrSet[_loc2_][_loc1_] = new Array();
         _loc1_ = _loc1_ + 1;
      }
      _loc2_ = _loc2_ + 1;
   }
}
function fInitAllTiles()
{
   trace("<<< fInitAllTiles " + arrTiles.length);
   arrDeck = new Array();
   var _loc1_ = 0;
   while(_loc1_ < arrTiles.length)
   {
      arrTiles[_loc1_]._x = numDeckX;
      arrTiles[_loc1_]._y = numDeckY;
      arrTiles[_loc1_]._visible = false;
      arrTiles[_loc1_].numLayer = 0;
      arrTiles[_loc1_].reshuffle = false;
      arrTiles[_loc1_].removing = false;
      arrTiles[_loc1_].freeTop = false;
      arrTiles[_loc1_].freeSide = false;
      arrTiles[_loc1_].arrSet = new Array({x:-1,y:-1});
      arrTiles[_loc1_].swapDepths(100 + _loc1_);
      _loc1_ = _loc1_ + 1;
   }
   arrDeck = arrTiles.slice(0);
   objFirstSelected = null;
}
function fHideAllTiles()
{
   trace("<<< fHideAllTiles " + arrDeck.length);
   var _loc1_;
   if(arrDeck.length > 0 && arrDeck.length != undefined)
   {
      _loc1_ = arrDeck.length - 1;
      while(_loc1_ >= 0)
      {
         arrDeck[_loc1_]._visible = false;
         _loc1_ = _loc1_ - 1;
      }
   }
}
function fShowAllTiles()
{
   trace("<<< fShowAllTiles " + arrDeck.length);
   if(mahjongg.isInGame == false)
   {
      return undefined;
   }
   var _loc1_;
   if(arrDeck.length > 0 && arrDeck.length != undefined)
   {
      _loc1_ = arrDeck.length - 1;
      while(_loc1_ >= 0)
      {
         arrDeck[_loc1_]._visible = true;
         _loc1_ = _loc1_ - 1;
      }
   }
}
function fRemoveAllTiles()
{
   CLogger.trace("^^^^^^^^^^^ fRemoveAllTiles" + arrTiles.length);
   trace("<<< fRemoveAllTiles");
   if(arrTiles.length <= 0)
   {
      return undefined;
   }
   var _loc1_ = arrTiles.length - 1;
   while(_loc1_ >= 0)
   {
      arrTiles[_loc1_].swapDepths(1000);
      arrTiles[_loc1_].removeMovieClip();
      _loc1_ = _loc1_ - 1;
   }
   arrTiles.splice(0);
}
function fCreateTiles()
{
   fRemoveAllTiles();
   CLogger.trace("<<<<<<<<<<<<< fCreateTiles" + fRemoveAllTiles);
   trace("<<<< fCreateTiles");
   var numCnt = arrTilesDef.length;
   var numTilesCnt = 0;
   var i = 0;
   while(i < numCnt)
   {
      var j = 0;
      while(j < arrTilesDef[i].copy)
      {
         numTilesCnt++;
         createEmptyMovieClip("Tile" + numTilesCnt,100 + numTilesCnt);
         var newTile = eval("Tile" + numTilesCnt);
         newTile.clipName = arrTilesDef[i].clipName;
         newTile.name = arrTilesDef[i].name;
         newTile.suit = arrTilesDef[i].suit;
         newTile.cost = arrTilesDef[i].cost;
         newTile.match = arrTilesDef[i].match;
         newTile.hint = arrTilesDef[i].hint;
         newTile.value = arrTilesDef[i].value;
         newTile.attachMovie(strPrefix + arrTilesDef[i].clipName,"image",1);
         if(newTile.image.animation != undefined)
         {
            newTile.image.animation.gotoAndStop(1);
         }
         newTile.attachMovie(strPrefix + "TileBtn","button",2);
         newTile.button._x = numTileWidth / 2;
         newTile.button._y = numTileHeight / 2;
         arrTiles.push(newTile);
         j++;
      }
      i++;
   }
}
function fShowHintForTile(a_Tile)
{
   mcHint.tile.removeMovieClip();
   mcHint.txtTileName.text = "";
   mcHint.txtPoints.text = "";
   if(fIsTopFree(a_Tile) == false)
   {
      return undefined;
   }
   if(blnAnimation && a_Tile.image.animation != undefined)
   {
      a_Tile.image.animation.gotoAndPlay(2);
   }
   mcHint.attachMovie("front " + a_Tile.clipName,"tile",1);
   mcHint.tile._x = (- mcHint.tile._width) / 2;
   mcHint.tile._y = (- mcHint.tile._height) / 2;
   if(a_Tile.cost < 100)
   {
      mcHint.txtPoints.text = "value: " + a_Tile.cost * 50;
   }
   else
   {
      mcHint.txtPoints.text = "value: " + a_Tile.cost;
   }
}
function fDecodeTilesSet(a_set)
{
   var _loc6_ = Math.floor(a_set.length / 3);
   var _loc1_ = 0;
   var _loc2_;
   var _loc4_;
   var _loc3_;
   var _loc5_;
   while(_loc1_ < _loc6_)
   {
      if(arrDeck[_loc1_] == undefined)
      {
         break;
      }
      _loc2_ = a_set.substr(_loc1_ * 3,3);
      _loc4_ = _loc2_.charCodeAt(0) - 65;
      _loc3_ = _loc2_.charCodeAt(1) - 65;
      _loc5_ = _loc2_.charCodeAt(2) - 65;
      arrDeck[_loc1_].arrSet[0].x = _loc4_;
      arrDeck[_loc1_].arrSet[0].y = _loc3_;
      arrDeck[_loc1_].numLayer = _loc5_;
      arrSet[_loc4_][_loc3_].push(arrDeck[_loc1_]);
      _loc1_ = _loc1_ + 1;
   }
}
function fArrangeTiles2D()
{
   var _loc6_ = arrDeck.length;
   var _loc1_ = 0;
   var _loc4_;
   var _loc3_;
   var _loc2_;
   var _loc5_;
   while(_loc1_ < _loc6_)
   {
      _loc4_ = arrDeck[_loc1_].arrSet[0].x;
      _loc3_ = arrDeck[_loc1_].arrSet[0].y;
      _loc2_ = arrDeck[_loc1_].numLayer;
      arrDeck[_loc1_]._x = numGridX + numTileWidth * _loc4_;
      arrDeck[_loc1_]._y = numGridY + numTileHeight * _loc3_ - (_loc2_ - 1) * numTileThickness;
      arrDeck[_loc1_].numDepth = 2000 + _loc2_ + _loc3_ * 1000 + 10 * (numSetX - _loc4_);
      arrDeck[_loc1_].swapDepths(arrDeck[_loc1_].numDepth);
      _loc5_ = new Color(arrDeck[_loc1_]);
      _loc5_.setTransform(arrColorTransform[_loc2_ - 1]);
      _loc1_ = _loc1_ + 1;
   }
}
function fArrangeTiles3D()
{
   trace("<<< fArrangeTiles3D");
   var _loc6_ = arrDeck.length;
   if(_loc6_ == undefined)
   {
      return undefined;
   }
   var _loc1_ = 0;
   var _loc4_;
   var _loc3_;
   var _loc2_;
   var _loc5_;
   while(_loc1_ < _loc6_)
   {
      _loc4_ = arrDeck[_loc1_].arrSet[0].x;
      _loc3_ = arrDeck[_loc1_].arrSet[0].y;
      _loc2_ = arrDeck[_loc1_].numLayer - 1;
      arrDeck[_loc1_]._x = -35 + 40 * _loc4_ + 27.4 * _loc3_ + _loc2_ * 0.8;
      arrDeck[_loc1_]._y = 210 - 14.4 * _loc4_ + 43.5 * _loc3_ - _loc2_ * 13.7;
      arrDeck[_loc1_].numDepth = 2000 + _loc2_ + _loc3_ * 1000 + 10 * (numSetX - _loc4_);
      arrDeck[_loc1_].swapDepths(arrDeck[_loc1_].numDepth);
      _loc5_ = new Color(arrDeck[_loc1_]);
      _loc5_.setTransform(arrColorTransform[_loc2_]);
      _loc1_ = _loc1_ + 1;
   }
}
function fSuffleTiles()
{
   var _loc4_ = arrDeck.length;
   var _loc1_ = 0;
   var _loc2_;
   var _loc3_;
   while(_loc1_ < _loc4_)
   {
      _loc2_ = g_fGetRandomValue(_loc4_);
      _loc3_ = arrDeck[_loc1_];
      arrDeck[_loc1_] = arrDeck[_loc2_];
      arrDeck[_loc2_] = _loc3_;
      _loc1_ = _loc1_ + 1;
   }
}
function fSetReshuffleTile()
{
   trace("fSetReshuffleTile");
   var _loc1_ = g_fGetRandomValue(arrDeck.length);
   arrDeck[_loc1_].reshuffle = true;
}
function fClickOnTile(a_Tile)
{
   if(!g_blnGameStarted || !g_blnPlayEnable || g_blnGameOver || g_blnDisconnected)
   {
      return undefined;
   }
   if(!g_objUser.blnTurn)
   {
      sndWrong.start();
      return undefined;
   }
   if(mahjongg.isSingle && a_Tile.image._currentframe > 1)
   {
      return undefined;
   }
   fSelectTile(a_Tile,g_objUser.numUserId);
}
function fSelectTile(a_Tile, a_UserId)
{
   var _loc2_;
   var _loc3_;
   if(objFirstSelected != null)
   {
      if(objFirstSelected == a_Tile)
      {
         fShowTileSelected(a_Tile,false);
         objFirstSelected = null;
      }
      else
      {
         if(!fCheckIsTileFree(a_Tile))
         {
            sndWrong.start();
            return undefined;
         }
         _loc2_ = objFirstSelected._name;
         _loc3_ = a_Tile._name;
         if((objFirstSelected.match == "wand" || a_Tile.match == "wand") && fCheckMatchForPair(objFirstSelected,a_Tile))
         {
            fShowTileSelected(a_Tile,true);
            cGamePlugin.sendXML("<tr bid=\"" + cGamePlugin._nBoardId + "\"><t x=\"" + objFirstSelected.arrSet[0].x + "\" y=\"" + objFirstSelected.arrSet[0].y + "\" z=\"" + (objFirstSelected.numLayer - 1) + "\" /><t x=\"" + a_Tile.arrSet[0].x + "\" y=\"" + a_Tile.arrSet[0].y + "\" z=\"" + (a_Tile.numLayer - 1) + "\" /></tr>");
            objFirstSelectedTemp0 = a_Tile;
            objFirstSelectedTemp1 = objFirstSelected;
            if(mahjongg.isSingle)
            {
               cGamePlugin.receiveXML("<tr><t x=\"" + objFirstSelected.arrSet[0].x + "\" y=\"" + objFirstSelected.arrSet[0].y + "\" z=\"" + (objFirstSelected.numLayer - 1) + "\" /><t x=\"" + a_Tile.arrSet[0].x + "\" y=\"" + a_Tile.arrSet[0].y + "\" z=\"" + (a_Tile.numLayer - 1) + "\" /></tr>");
            }
         }
         else if(fCheckMatchForPair(objFirstSelected,a_Tile))
         {
            fShowTileSelected(a_Tile,true);
            cGamePlugin.sendXML("<tr bid=\"" + cGamePlugin._nBoardId + "\"><t x=\"" + objFirstSelected.arrSet[0].x + "\" y=\"" + objFirstSelected.arrSet[0].y + "\" z=\"" + (objFirstSelected.numLayer - 1) + "\" /><t x=\"" + a_Tile.arrSet[0].x + "\" y=\"" + a_Tile.arrSet[0].y + "\" z=\"" + (a_Tile.numLayer - 1) + "\" /></tr>");
            objFirstSelectedTemp0 = a_Tile;
            objFirstSelectedTemp1 = objFirstSelected;
            if(mahjongg.isSingle)
            {
               cGamePlugin.receiveXML("<tr><t x=\"" + objFirstSelected.arrSet[0].x + "\" y=\"" + objFirstSelected.arrSet[0].y + "\" z=\"" + (objFirstSelected.numLayer - 1) + "\" /><t x=\"" + a_Tile.arrSet[0].x + "\" y=\"" + a_Tile.arrSet[0].y + "\" z=\"" + (a_Tile.numLayer - 1) + "\" /></tr>");
            }
         }
         else
         {
            fShowTileSelected(objFirstSelected,false);
            fShowTileSelected(a_Tile,true);
            objFirstSelected = a_Tile;
         }
      }
   }
   else if(!fCheckIsTileFree(a_Tile))
   {
      trace("============================== FIRST NOT FREE " + a_Tile);
      if(!g_blnRestoreGame)
      {
         sndWrong.start();
      }
   }
   else if(a_Tile.match == "freeze" || a_Tile.match == "shuffle")
   {
      _loc2_ = a_Tile._name;
      fShowTileSelected(a_Tile,true);
      cGamePlugin.sendXML("<tr bid=\"" + cGamePlugin._nBoardId + "\"><t x=\"" + a_Tile.arrSet[0].x + "\" y=\"" + a_Tile.arrSet[0].y + "\" z=\"" + (a_Tile.numLayer - 1) + "\" /></tr>");
      if(mahjongg.isSingle && a_Tile.match == "freeze")
      {
         trace(mcAvatar1.mcTimer.getTimer() + "dddddddd");
         if(mcAvatar1.mcTimer.getTimer() != 0)
         {
            fFreezeGame(8000);
            fShowTileSelected(a_Tile,false);
            fRemovePairOfTiles(a_Tile,a_Tile);
         }
      }
      if(mahjongg.isSingle && a_Tile.match == "shuffle")
      {
         if(a_Tile.image._currentframe == 1)
         {
            fShowTileSelected(a_Tile,false);
            fRemovePairOfTiles(a_Tile,a_Tile);
            singleServer.shuffle();
         }
      }
      objFirstSelectedTemp0 = a_Tile;
      objFirstSelectedTemp1 = objFirstSelected;
   }
   else
   {
      fShowTileSelected(a_Tile,true);
      objFirstSelected = a_Tile;
   }
}
function fCheckMatchForPair(a_Tile1, a_Tile2)
{
   if(a_Tile1 == undefined || a_Tile2 == undefined)
   {
      return false;
   }
   if(!fIsTopFree(a_Tile1) || !fIsTopFree(a_Tile2))
   {
      return false;
   }
   if(a_Tile1.match == "wand" || a_Tile2.match == "wand")
   {
      return true;
   }
   if(a_Tile1.match == "freeze" || a_Tile2.match == "freeze")
   {
      return false;
   }
   if(a_Tile1.match == "clip" && a_Tile2.match == "clip" && a_Tile1.clipName == a_Tile2.clipName)
   {
      return true;
   }
   if(a_Tile1.match == "suit" && a_Tile2.match == "suit" && a_Tile1.suit == a_Tile2.suit)
   {
      return true;
   }
   if(a_Tile1.match == "points" && a_Tile2.match == "points" && a_Tile1.clipName == a_Tile2.clipName)
   {
      return true;
   }
   if(a_Tile1.match == "time" && a_Tile2.match == "time" && a_Tile1.clipName == a_Tile2.clipName)
   {
      return true;
   }
   return false;
}
function fRemovePairOfTiles(a_Tile1, a_Tile2)
{
   if(mahjongg.isSingle && a_Tile1.match == "time" && a_Tile2.match == "time")
   {
      singleTimeBonus(a_Tile1);
   }
   var _loc3_;
   if(mahjongg.isSingle && a_Tile1.match != "wand" && a_Tile2.match != "wand")
   {
      _loc3_ = a_Tile1.cost;
      if(_loc3_ > 100)
      {
         _loc3_ /= 50;
      }
      if(singleServer.isPlayerMove)
      {
         mcAvatar1.changeScore(_loc3_ * 50);
         singleServer.numCompletedMoves++;
      }
      if(!singleServer.isPlayerMove)
      {
         mcAvatar2.changeScore(_loc3_ * 50);
      }
   }
   if(!g_blnRestoreGame)
   {
      if(a_Tile1.match == "wand" || a_Tile2.match == "wand")
      {
         sndMagic.start();
      }
      else if(a_Tile1.match == "shuffle")
      {
         sndReshuffle.start();
      }
      else
      {
         sndCorrect.start();
      }
   }
   objFirstSelected = null;
   var _loc4_ = false;
   fRemoveFromSet(a_Tile1);
   fRemoveFromDeck(a_Tile1);
   a_Tile1.removing = true;
   if(a_Tile1.freeSide == "left")
   {
      a_Tile1.swapDepths(2000 + a_Tile1.arrSet[0].y * 1000 + 500);
   }
   if(a_Tile1.image.animation == undefined || !blnAnimation)
   {
      a_Tile1.step = 0;
      arrRemoving.push(a_Tile1);
   }
   else
   {
      a_Tile1.image.gotoAndPlay(2);
   }
   if(a_Tile2 != undefined)
   {
      fRemoveFromSet(a_Tile2);
      fRemoveFromDeck(a_Tile2);
      a_Tile2.removing = true;
      if(a_Tile2.freeSide == "left")
      {
         a_Tile2.swapDepths(2000 + a_Tile2.arrSet[0].y * 1000 + 500);
      }
      if(a_Tile2.image.animation == undefined || !blnAnimation)
      {
         a_Tile2.step = 0;
         arrRemoving.push(a_Tile2);
      }
      else
      {
         a_Tile2.image.gotoAndPlay(2);
      }
   }
   if(mahjongg.isSingle && singleServer.isPlayerMove)
   {
      ROOT.fCheckNoMoreMatches();
   }
}
function fFreezeGame(nTimeOut)
{
   if(!g_blnRestoreGame)
   {
      isTimeOutOn = true;
      mcTimer.stopTimer();
      g_blnPlayEnable = false;
      fShowMessage("Freeze",2);
      sndFreeze.start();
      if(mahjongg.isSingle)
      {
         numFreeze = getTimer();
      }
      else
      {
         numFreezeInt = setTimeout(this,"fAntiFreeze",nTimeOut);
      }
   }
}
function fAntiFreeze()
{
   isTimeOutOn = false;
   if(!mahjongg.isSingle)
   {
      clearInterval(numFreezeInt);
   }
   if(g_blnGameOver || g_lvlScoreBoard._visible)
   {
      return undefined;
   }
   if(g_objUser.blnTurn || mahjongg.isSingle)
   {
      fShowMessage("GO!",1);
   }
   _global.setTimeout(mcTimer,"startTimer",1500);
   g_blnPlayEnable = true;
}
function fQuickReshuffle()
{
   clearInterval(numReshuffleInt);
   fReshuffle(0);
   fEndReshuffle();
}
function fStartReshuffle()
{
   if(arrDeck.length <= 1)
   {
      return undefined;
   }
   blnReshuffling = true;
   mcTimer.stopTimer();
   g_blnPlayEnable = false;
   g_blnStepExecute = false;
}
function fReshuffle(a_num)
{
   trace("fReshuffle");
   var _loc6_ = arrDeck.length;
   var _loc9_ = _loc6_;
   var _loc8_ = a_num * _loc9_;
   var _loc7_ = (a_num + 1) * _loc9_;
   if(_loc7_ >= _loc6_)
   {
      _loc7_ = _loc6_;
   }
   var _loc1_ = _loc8_;
   var _loc2_;
   var _loc3_;
   var _loc5_;
   var _loc4_;
   while(_loc1_ < _loc7_)
   {
      g_numRandomSeed = random(_loc6_);
      _loc2_ = g_fGetRandomValue(_loc6_);
      if(arrDeck[_loc1_] == undefined)
      {
         break;
      }
      _loc3_ = new Object();
      _loc3_.arrSet = arrDeck[_loc1_].arrSet.slice(0);
      _loc3_.numLayer = arrDeck[_loc1_].numLayer;
      _loc3_.numDepth = arrDeck[_loc1_].numDepth;
      _loc3_.x = arrDeck[_loc1_]._x;
      _loc3_.y = arrDeck[_loc1_]._y;
      fRemoveFromSet(arrDeck[_loc1_]);
      arrSet[arrDeck[_loc2_].arrSet[0].x][arrDeck[_loc2_].arrSet[0].y].push(arrDeck[_loc1_]);
      arrDeck[_loc1_].arrSet = arrDeck[_loc2_].arrSet.slice(0);
      arrDeck[_loc1_].numLayer = arrDeck[_loc2_].numLayer;
      arrDeck[_loc1_].numDepth = arrDeck[_loc2_].numDepth;
      arrDeck[_loc1_].freeTop = false;
      arrDeck[_loc1_].freeSide = false;
      arrDeck[_loc1_]._x = arrDeck[_loc2_]._x;
      arrDeck[_loc1_]._y = arrDeck[_loc2_]._y;
      arrDeck[_loc1_]._visible = false;
      fRemoveFromSet(arrDeck[_loc2_]);
      arrSet[_loc3_.arrSet[0].x][_loc3_.arrSet[0].y].push(arrDeck[_loc2_]);
      arrDeck[_loc2_].arrSet = _loc3_.arrSet.slice(0);
      arrDeck[_loc2_].numLayer = _loc3_.numLayer;
      arrDeck[_loc2_].numDepth = _loc3_.numDepth;
      arrDeck[_loc2_].freeTop = false;
      arrDeck[_loc2_].freeSide = false;
      arrDeck[_loc2_]._x = _loc3_.x;
      arrDeck[_loc2_]._y = _loc3_.y;
      arrDeck[_loc1_].swapDepths(arrDeck[_loc1_].numDepth);
      _loc5_ = new Color(arrDeck[_loc1_]);
      _loc5_.setTransform(arrColorTransform[arrDeck[_loc1_].numLayer - 1]);
      arrDeck[_loc2_].swapDepths(arrDeck[_loc2_].numDepth);
      _loc4_ = new Color(arrDeck[_loc2_]);
      _loc4_.setTransform(arrColorTransform[arrDeck[_loc2_].numLayer - 1]);
      _loc1_ = _loc1_ + 1;
   }
}
function fEndReshuffle()
{
   trace("EndReshuffle");
   blnReshuffling = false;
   var _loc2_;
   var _loc1_;
   if(!g_blnRestoreGame)
   {
      _loc2_ = arrDeck.length;
      _loc1_ = 0;
      while(_loc1_ < _loc2_)
      {
         arrDeck[_loc1_]._visible = true;
         _loc1_ = _loc1_ + 1;
      }
      if(g_objUser.blnTurn)
      {
         fCheckNoMoreMatches();
      }
      if(blnAnimation)
      {
         mcTimer.startTimer();
      }
      g_blnPlayEnable = true;
   }
   g_blnStepExecute = true;
}
function fRemoveFromSet(a_Tile)
{
   var _loc2_ = arrSet[a_Tile.arrSet[0].x][a_Tile.arrSet[0].y];
   var _loc1_;
   if(_loc2_.length > 0)
   {
      _loc1_ = _loc2_.length - 1;
      while(_loc1_ >= 0)
      {
         if(_loc2_[_loc1_] == a_Tile)
         {
            _loc2_.splice(_loc1_,1);
            return undefined;
         }
         _loc1_ = _loc1_ - 1;
      }
   }
}
function fRemoveFromDeck(a_Tile)
{
   var _loc1_;
   if(arrDeck.length != undefined)
   {
      _loc1_ = 0;
      while(_loc1_ < arrDeck.length)
      {
         if(arrDeck[_loc1_] == a_Tile)
         {
            arrDeck.splice(_loc1_,1);
            return undefined;
         }
         _loc1_ = _loc1_ + 1;
      }
   }
}
function fShowTileSelected(a_Tile, a_flag)
{
   if(a_Tile == undefined)
   {
      return undefined;
   }
   if(a_flag)
   {
      a_Tile.select.removeMovieClip();
      a_Tile.attachMovie(strPrefix + "selected","select",3);
      a_Tile.select._alpha = 75;
   }
   else
   {
      a_Tile.select.removeMovieClip();
   }
}
function fTimeBonus(a_Tile, a_UserId)
{
   var _loc1_ = new Object();
   if(a_UserId == g_objPlayer1.numUserId)
   {
      _loc1_ = mcAvatar1.mcTimer;
   }
   else if(a_UserId == g_objPlayer2.numUserId)
   {
      _loc1_ = mcAvatar2.mcTimer;
   }
   var _loc2_ = 0;
   if(a_Tile.clipName == "time 25")
   {
      _loc2_ = 0.25;
   }
   else if(a_Tile.clipName == "time 75")
   {
      _loc2_ = 0.75;
   }
   if(_loc1_.getTimer() == 0)
   {
      if(!g_blnRestoreGame)
      {
         _loc1_.startTimerAt(g_objPlayer1.numTurnTime * _loc2_);
      }
   }
   else
   {
      _loc1_.setTimer(_loc1_.getTimer() + g_objPlayer1.numTurnTime * _loc2_);
   }
}
function singleTimeBonus(a_Tile)
{
   var _loc1_ = new Object();
   var _loc2_ = 0;
   if(singleServer.isPlayerMove)
   {
      _loc1_ = mcAvatar1.mcTimer;
   }
   else
   {
      _loc1_ = mcAvatar2.mcTimer;
   }
   if(a_Tile.clipName == "time 25")
   {
      _loc2_ = 0.25;
   }
   else if(a_Tile.clipName == "time 75")
   {
      _loc2_ = 0.75;
   }
   if(_loc1_.getTimer() == 0)
   {
      if(!g_blnRestoreGame)
      {
         _loc1_.startTimerAt(g_objPlayer1.numTurnTime * _loc2_);
      }
   }
   _loc1_.startTimerAt(_loc1_.getTimer() + 20 * _loc2_);
}
function fCheckIsTileFree(a_Tile)
{
   if(fIsTopFree(a_Tile))
   {
      if(fIsRightFree(a_Tile))
      {
         a_Tile.freeSide = "right";
         return true;
      }
      if(fIsLeftFree(a_Tile))
      {
         a_Tile.freeSide = "left";
         return true;
      }
      a_Tile.freeSide = "none";
      return false;
   }
   return false;
}
function fIsTopFree(a_Tile)
{
   if(a_Tile.freeTop)
   {
      return true;
   }
   var _loc4_ = true;
   var _loc2_ = arrSet[a_Tile.arrSet[0].x][a_Tile.arrSet[0].y];
   var _loc1_;
   if(_loc2_.length > 0)
   {
      _loc1_ = _loc2_.length - 1;
      while(_loc1_ >= 0)
      {
         if(_loc2_[_loc1_].numLayer > a_Tile.numLayer)
         {
            _loc4_ = false;
            break;
         }
         _loc1_ = _loc1_ - 1;
      }
   }
   a_Tile.freeTop = _loc4_;
   return _loc4_;
}
function fIsRightFree(a_Tile)
{
   var _loc3_ = true;
   var _loc2_ = arrSet[a_Tile.arrSet[0].x + 1][a_Tile.arrSet[0].y];
   var _loc1_;
   if(_loc2_ != undefined)
   {
      _loc1_ = 0;
      while(_loc1_ < _loc2_.length)
      {
         if(_loc2_[_loc1_].numLayer >= a_Tile.numLayer)
         {
            _loc3_ = false;
            break;
         }
         _loc1_ = _loc1_ + 1;
      }
   }
   return _loc3_;
}
function fIsLeftFree(a_Tile)
{
   var _loc3_ = true;
   var _loc2_ = arrSet[a_Tile.arrSet[0].x - 1][a_Tile.arrSet[0].y];
   var _loc1_;
   if(_loc2_ != undefined)
   {
      _loc1_ = 0;
      while(_loc1_ < _loc2_.length)
      {
         if(_loc2_[_loc1_].numLayer >= a_Tile.numLayer)
         {
            _loc3_ = false;
            break;
         }
         _loc1_ = _loc1_ + 1;
      }
   }
   return _loc3_;
}
function fRemovingTiles()
{
   if(arrRemoving.length == 0 || arrRemoving.length == null)
   {
      return undefined;
   }
   var _loc1_ = arrRemoving.length - 1;
   while(_loc1_ >= 0)
   {
      if(arrRemoving[_loc1_].step > 3 || !blnAnimation || g_blnRestoreGame)
      {
         arrRemoving[_loc1_].removeMovieClip();
         arrRemoving.splice(_loc1_,1);
      }
      else
      {
         if(arrRemoving[_loc1_].freeSide == "right")
         {
            arrRemoving[_loc1_]._x += numStepX;
            arrRemoving[_loc1_]._y -= numStepY;
         }
         else if(arrRemoving[_loc1_].freeSide == "left")
         {
            arrRemoving[_loc1_]._x -= numStepX;
            arrRemoving[_loc1_]._y += numStepY;
         }
         else
         {
            arrRemoving[_loc1_]._alpha -= 20;
         }
         arrRemoving[_loc1_].step++;
      }
      _loc1_ = _loc1_ - 1;
   }
}
function fChangeLayout()
{
   trace("<<< fChangeLayout " + arrDeck.length);
   strPrefix = !blnLayout2d ? "" : "front ";
   fHideAllTiles();
   if(blnLayout2d)
   {
      mcGrid.gotoAndStop("2d");
      numStepX = 3;
      numStepY = 0;
      fArrangeTiles2D();
   }
   else
   {
      mcGrid.gotoAndStop("3d");
      numStepX = 3;
      numStepY = 1;
      fArrangeTiles3D();
   }
   var _loc1_ = 0;
   while(_loc1_ < arrDeck.length)
   {
      fChangeTileLayout(arrDeck[_loc1_]);
      _loc1_ = _loc1_ + 1;
   }
   fShowAllTiles();
}
function fChangeTileLayout(a_Tile)
{
   a_Tile.image.removeMovieClip();
   a_Tile.attachMovie(strPrefix + a_Tile.clipName,"image",1);
   if(a_Tile.image.animation != undefined)
   {
      a_Tile.image.animation.gotoAndStop(1);
   }
   a_Tile.button.removeMovieClip();
   a_Tile.attachMovie(strPrefix + "TileBtn","button",2);
   if(objFirstSelected == a_Tile)
   {
      fShowTileSelected(a_Tile,true);
   }
}
function fChangeScoreForPlayer(a_Points, a_UserId)
{
   if(a_UserId == g_objPlayer1.numUserId)
   {
      mcAvatar1.changeScore(a_Points);
   }
   else if(a_UserId == g_objPlayer2.numUserId)
   {
      mcAvatar2.changeScore(a_Points);
   }
}
function fSendStepToServer(a_TileName1, a_TileName2)
{
   var _loc1_;
   var _loc2_;
   if(a_TileName1 != undefined && a_TileName2 != undefined)
   {
      _loc1_ = mcAvatar.getScore();
      _loc2_ = mcTimer.getTimer();
   }
}
function fCheckNoMoreMatches()
{
   trace("check");
   if(blnReshuffling)
   {
      return undefined;
   }
   var _loc4_ = arrDeck.length;
   var _loc3_ = 0;
   while(_loc3_ < _loc4_)
   {
      if(fCheckIsTileFree(arrDeck[_loc3_]))
      {
         if(arrDeck[_loc3_].match == "shuffle")
         {
            return undefined;
         }
         if(arrDeck[_loc3_].match == "freeze")
         {
            return undefined;
         }
      }
      _loc3_ = _loc3_ + 1;
   }
   _loc3_ = 0;
   var _loc2_;
   while(_loc3_ < _loc4_)
   {
      if(fCheckIsTileFree(arrDeck[_loc3_]))
      {
         if(arrDeck[_loc3_].match == "wand")
         {
            return false;
         }
         _loc2_ = _loc4_ - 1;
         while(_loc2_ >= 0)
         {
            if(_loc3_ != _loc2_ && fCheckIsTileFree(arrDeck[_loc2_]))
            {
               if(fCheckMatchForPair(arrDeck[_loc3_],arrDeck[_loc2_]))
               {
                  return undefined;
               }
            }
            _loc2_ = _loc2_ - 1;
         }
      }
      _loc3_ = _loc3_ + 1;
   }
   if(mahjongg.isSingle)
   {
      mcEnterFramer.swapDepths(50000);
      mcEnterFramer.removeMovieClip();
   }
   showAlert("No More Matches");
   mcTimer.stopTimer();
   _global.setTimeout(fGameOver,5000);
   fCheckNoMoreMatches = null;
}
function checkHint()
{
   var _loc3_ = arrDeck.length;
   var _loc2_ = 0;
   var _loc1_;
   while(_loc2_ < _loc3_)
   {
      if(fCheckIsTileFree(arrDeck[_loc2_]))
      {
         _loc1_ = _loc3_ - 1;
         while(_loc1_ >= 0)
         {
            if(_loc2_ != _loc1_ && fCheckIsTileFree(arrDeck[_loc1_]))
            {
               if(fCheckMatchForPair(arrDeck[_loc2_],arrDeck[_loc1_]))
               {
                  return [arrDeck[_loc2_],arrDeck[_loc1_]];
               }
            }
            _loc1_ = _loc1_ - 1;
         }
      }
      _loc2_ = _loc2_ + 1;
   }
   _loc2_ = 0;
   while(_loc2_ < _loc3_)
   {
      if(fCheckIsTileFree(arrDeck[_loc2_]))
      {
         if(arrDeck[_loc2_].match == "shuffle")
         {
            return [arrDeck[_loc2_],arrDeck[_loc2_]];
         }
         if(arrDeck[_loc2_].match == "freeze")
         {
            return [arrDeck[_loc2_],arrDeck[_loc2_]];
         }
      }
      _loc2_ = _loc2_ + 1;
   }
   if(mahjongg.isSingle)
   {
      ROOT.fCheckNoMoreMatches();
   }
}
function fGameOver(a_reason)
{
   CLogger.trace("<<<<< gameover called" + singleServer + " " + mahjongg.isSingle + " " + singleServer.numPlayerScore + " " + singleServer.numOpponentScore);
   trace("<<<<< fGameOver called");
   if(g_blnGameOver)
   {
      return undefined;
   }
   g_fSendStep("<hidetiles />");
   var _loc3_ = -1;
   var _loc2_;
   var _loc4_;
   if(mcAvatar.numLives <= 0)
   {
      _loc3_ = g_objUser.numUserId != g_objPlayer1.numUserId ? g_objPlayer1.numUserId : g_objPlayer2.numUserId;
   }
   else
   {
      _loc2_ = mcAvatar1.getScore();
      _loc4_ = mcAvatar2.getScore();
      if(_loc2_ > _loc4_)
      {
         _loc3_ = g_objPlayer1.numUserId;
      }
      else if(_loc2_ < _loc4_)
      {
         _loc3_ = g_objPlayer2.numUserId;
      }
   }
   g_fGameOver(1,1);
   cGamePlugin.numScore = _loc2_;
   if(mahjongg.isSingle)
   {
      _parent.gameOver(singleServer.numPlayerScore,singleServer.numOpponentScore);
      CLogger.trace("<<<<< gameover " + _parent.gameOver);
      delete singleServer;
   }
   else
   {
      _parent.gameOver(mcAvatar1.getScore(),mcAvatar2.getScore(),a_reason);
   }
   mcTimer.stopTimer();
}
function showAlert($msg)
{
   mcAlertWindow.mc.txtMsg.text = $msg;
   mcAlertWindow.gotoAndPlay(2);
}
function fShowMessage(a_msg, a_time)
{
   if(a_msg == undefined || a_msg == "")
   {
      return undefined;
   }
   mcMessage.gotoAndStop(1);
   mcMessage.txtMsg.text = a_msg;
   mcMessage.txtMsg._y = (- mcMessage.txtMsg.textHeight) / 2;
   mcMessage.numDelay = a_time * 1000;
   mcMessage.gotoAndPlay("show");
}
function fTimerWarning()
{
   if(g_objUser.blnTurn)
   {
      sndTimerWarning.start();
      mcTimer.timerWarning = null;
   }
}
function fRemoveNextTile()
{
   var _loc2_ = g_fGetRandomValue(arrDeck.length);
   var _loc1_ = arrDeck[_loc2_];
   fRemoveFromSet(_loc1_);
   arrDeck.splice(_loc2_,1);
   _loc1_.step = 0;
   arrRemoving.push(_loc1_);
}
function fStartTimer()
{
   clearInterval(numStartTimerInt);
   g_blnPlayEnable = true;
   mcTimer.startTimer();
}
function u_fStartGame()
{
   g_blnGameOver = false;
   if(!mahjongg.isSingle)
   {
   }
   trace("u_fStartGame");
   fChangeLayout();
   mcHint.swapDepths(14990);
   mcMessage.swapDepths(15000);
   mcAvatar1.swapDepths(15001);
   mcAvatar2.swapDepths(15002);
   mcAlertWindow.swapDepths(15003);
   mcAvatar1.gotoAndPlay(2);
   mcAvatar2.gotoAndPlay(2);
   if(mcTimer.getTimer() > 0 && !mcMessage._visible)
   {
      if(g_objUser.blnTurn)
      {
         fShowMessage("Your turn\nGO!",1.2);
         sndTurn.start();
      }
      else
      {
         fShowMessage("Opponent\'s turn\nPlease wait.",1.2);
      }
      trace("ddddddddd");
   }
   g_blnPlayEnable = true;
   g_blnGameStarted = true;
}
function u_fInitGame()
{
   trace("u_fInitGame");
   _root._parent._parent._parent.MyApp.rConnector.send2debug("u_fInitGame","","");
   fRemoveAllTiles();
   u_fInitSounds();
   fCreateTiles();
   fInitAllTiles();
   fInitSetArray();
   recievePoleString();
   g_objPlayer1.blnLostLife = false;
   g_objPlayer2.blnLostLife = false;
}
function u_fInitSounds()
{
   sndMagic = new Sound(mcSoundHolder);
   sndMagic.attachSound("sndMagic");
   sndRollover = new Sound(mcSoundHolder);
   sndRollover.attachSound("sndRollover");
   sndClick = new Sound(mcSoundHolder);
   sndClick.attachSound("Button_Click");
   sndTimerWarning = new Sound(mcSoundHolder);
   sndTimerWarning.attachSound("Timer_Warning");
   sndStart = new Sound(mcSoundHolder);
   sndStart.attachSound("Start");
   sndCorrect = new Sound(mcSoundHolder);
   sndCorrect.attachSound("Correct");
   sndWrong = new Sound(mcSoundHolder);
   sndWrong.attachSound("Wrong");
   sndTurn = new Sound(mcSoundHolder);
   sndTurn.attachSound("newturn");
   sndLoseLife = new Sound(mcSoundHolder);
   sndLoseLife.attachSound("LoseLife");
   sndFreeze = new Sound(mcSoundHolder);
   sndFreeze.attachSound("SoundForFreeze");
   sndReshuffle = new Sound(mcSoundHolder);
   sndReshuffle.attachSound("ReshuffleSnd");
}
function callGameOver($reason)
{
   CLogger.trace("callGameOver called");
   mcTimer.stopTimer();
   _parent.gameOver(cGamePlugin.numUserScore,cGamePlugin.numOpponentScore,$reason);
}
function u_fSetTurn(a_XMLPacket)
{
   if(g_objPlayer1.blnTurn)
   {
      mcAvatar2.mcTimer.stopTimer();
      mcAvatar2.mcTimer.setTimer(0);
      mcTimer = mcAvatar1.mcTimer;
   }
   else if(g_objPlayer2.blnTurn)
   {
      mcAvatar1.mcTimer.stopTimer();
      mcAvatar1.mcTimer.setTimer(0);
      mcTimer = mcAvatar2.mcTimer;
   }
   if(blnFirstTurn)
   {
      mcTimer.setTimer(g_objPlayer1.numTurnTime / 2);
   }
   else
   {
      mcTimer.setTimer(g_objPlayer1.numTurnTime);
   }
   var _loc1_ = new Color(mcAvatar1.mcFrame);
   _loc1_.setRGB(16750848);
   _loc1_ = new Color(mcAvatar2.mcFrame);
   _loc1_.setRGB(16750848);
   _loc1_ = new Color(mcAvatar.mcFrame);
   _loc1_.setRGB(16777215);
   if(g_objUser.blnTurn)
   {
      mcTimer.setWarningTime(10);
      mcTimer.timerWarning = fTimerWarning;
      mcAvatar.numRemovePairs = 0;
      if(!g_blnRestoreGame)
      {
         fShowMessage("Your turn\nGO!",1.2);
         sndTurn.start();
      }
   }
   else
   {
      if(g_objUser.blnLostLife)
      {
         if(!g_blnRestoreGame)
         {
            showAlert("Time\'s up\nYou lost a life because you didn\'t make a match.");
         }
         g_objUser.blnLostLife = false;
      }
      else if(!g_blnRestoreGame)
      {
         if(blnFirstTurn)
         {
            fShowMessage("Wait",1.2);
         }
         else
         {
            fShowMessage("Time\'s up",1.2);
         }
      }
      mcTimer.timerWarning = null;
      mcTimer.timesRunOut = null;
   }
   if(!g_blnRestoreGame)
   {
      numStartTimerInt = setInterval(fStartTimer,1700);
   }
   blnFirstTurn = false;
}
function u_fPreopenOptions()
{
   mcOptions.setBoard2d(blnLayout2d);
   mcOptions.setAnimation(blnAnimation);
}
function u_fChangeOptions()
{
   blnAnimation = mcOptions.blnAnimation;
   if(blnLayout2d != mcOptions.blnLayout2d)
   {
      blnLayout2d = mcOptions.blnLayout2d;
      fChangeLayout();
   }
}
function u_fGameOver(a_winnerid, a_reason)
{
}
function clickOnPlayAgain()
{
   fShowMessage("waiting for opponent",1000);
}
function gamePause($bln)
{
   if(mahjongg.isSingle)
   {
      singleServer.isGamePause = $bln;
      if($bln)
      {
         mcTimer.stopTimer();
         numPauseTimeout = getTimer();
      }
      else
      {
         CLogger.trace("2    " + isTimeOutOn);
         if(!isTimeOutOn)
         {
            mcTimer.startTimer();
         }
         numFreeze += getTimer() - numPauseTimeout;
      }
   }
   _root.isPaused = $bln;
}
function setShortName($tf)
{
   var _loc3_;
   var _loc2_;
   if($tf.textWidth > $tf._width - 10)
   {
      $tf.text += "...";
      _loc3_ = $tf.textWidth;
      _loc2_ = _loc3_;
      while(_loc2_ >= $tf._width)
      {
         if($tf.textWidth <= $tf._width - 10)
         {
            break;
         }
         $tf.text = $tf.text.substring($tf.text.length - 4,0) + "...";
         _loc2_ = _loc2_ - 1;
      }
   }
}
function initialize()
{
   _nGameMode = Number(_parent.getGameMode());
   if(_nGameMode == 1)
   {
      cGamePlugin = _parent.getGamePlugin();
      cGamePlugin.setStage(this);
      cGamePlugin.THIS = this;
      _sUserName = _parent.getUserName();
      _parent.setChatBubbleCrds({x:50,y:565},{x:750,y:565});
      this.play();
   }
   else
   {
      initSinglePlayer();
   }
   CLogger.trace("----------- game plugin" + cGamePlugin + "  initgame " + u_fInitGame);
}
Stage.showMenu = false;
XML.prototype.ignoreWhite = true;
var g_arrXMLToSend = new Array();
var g_arrXMLReceived = new Array();
var g_arrGameSteps = new Array();
var g_blnInitialized = false;
var g_blnAllReady = false;
var g_blnPlayEnable = false;
var g_blnRestoreGame = false;
var g_blnStepExecute = false;
var g_blnGameStarted = false;
var g_blnGameOver = false;
var g_blnPracticeGame = false;
var g_blnDisconnected = false;
var g_blnDebug = false;
var g_numConnId = -1;
var g_numGameWidth = 800;
var g_numGameHeight = 600;
var g_numBackColor = 0;
var g_numRandomSeed = 166;
var g_numMAXRandomSeed = 256000;
var g_numPrize = 0;
var g_numGameTime = 0;
var g_numDisconnectTimer = 0;
var g_numDisconnectStartAt = 0;
var g_numLoadInterval = 0;
var g_numScoreBoardLevel = 9;
var g_lvlScoreBoard = null;
var g_strGameType = "00";
var g_strGameMode = "single";
var g_strPracticeOptions = "";
var g_strGameVersion = "ver 0.000";
var g_objUser = new Object();
var g_objPlayer1 = new Object();
var g_objPlayer2 = new Object();
var g_objSAOptions = new Object({arrItems:new Array()});
var g_sndGlobalSound = new Sound(this);
var tile0;
var tile1;
var strXMLReceive = "";
mcSBGExecuter.onEnterFrame = function()
{
   if(strXMLReceive != "")
   {
   }
   if(g_arrXMLReceived.length > 0)
   {
   }
   if(g_blnStepExecute && g_arrGameSteps.length > 0)
   {
   }
};
var g_numMsgDepth = 1000000;
var g_arrStdAnswersToCSA = new Array();
g_arrStdAnswersToCSA.readyforreceive = "<readyforreceive/>";
g_arrStdAnswersToCSA.gamestarted = "<gamestarted/>";
g_arrStdAnswersToCSA.gamefinished = "<gamefinished/>";
g_arrStdAnswersToCSA.readytogo = "<readytogo/>";
g_arrStdAnswersToCSA.gameloaded = "<gameloaded/>";
var g_arrStdPacketsFromCSA = new Array("agmstep","gameinitialize","standalone","practiceoptions","gameresign","gamestop","gamerestore","agmstartgame","agmrestoregame");
var g_arrStdStepPackets = new Array("setturn","exception","allarereadytogo","gamerstatusnotify","chairtimerreminder","scoreboard","gamefinished","timerstate","offerdraw","answerofferdraw","gameover","gameovermsg","allowtoplay","playerstimer");
var g_A = 3423313;
var g_C = 2435;
g_objSAOptions.addItem = function(a_name, a_value, a_type, a_modifier, a_arrConstraints)
{
   if(a_type == undefined || a_type != "checkbox" && a_type != "combobox" && a_type != "randomseed" && a_type != "integernumeric")
   {
      return undefined;
   }
   if(this.arrItems[a_name] == undefined)
   {
      this.arrItems[a_name] = new Object({name:a_name,type:a_type,value:a_value,modifier:a_modifier,arrConstraints:a_arrConstraints.slice(0)});
   }
   else
   {
      this.changeItem(a_name,a_value,a_type,a_modifier,a_arrConstraints);
   }
};
g_objSAOptions.changeItem = function(a_name, a_value, a_type, a_modifier, a_arrConstraints)
{
   if(a_name == undefined || a_name == "" || a_type == undefined || a_type != "checkbox" && a_type != "combobox" && a_type != "randomseed" && a_type != "integernumeric")
   {
      return undefined;
   }
   this.arrItems[a_name].type = a_type;
   this.arrItems[a_name].value = a_value;
   this.arrItems[a_name].modifier = a_modifier;
   this.arrItems[a_name].arrConstraints = a_arrConstraints.splice(0);
};
g_objSAOptions.removeItem = function(a_name)
{
   if(a_name == undefined || a_name == "" || this.arrItems[a_name] == undefined)
   {
      return undefined;
   }
   delete this.arrItems[a_name];
};
g_objSAOptions.getOptions = function()
{
   var _loc3_ = new XML("<practiceoptions/>").firstChild;
   var _loc2_;
   for(var _loc4_ in this.arrItems)
   {
      xmlItem = new XML("<item/>").firstChild;
      xmlItem.attributes.name = this.arrItems[_loc4_].name;
      xmlItem.attributes.value = this.arrItems[_loc4_].value;
      xmlItem.attributes.type = this.arrItems[_loc4_].type;
      xmlItem.attributes.modifier = this.arrItems[_loc4_].modifier;
      _loc2_ = 0;
      while(_loc2_ < this.arrItems[_loc4_].arrConstraints.length)
      {
         xmlConstraint = new XML("<constraint/>").firstChild;
         xmlConstraint.attributes.name = this.arrItems[_loc4_].arrConstraints[_loc2_].name;
         xmlConstraint.attributes.value = this.arrItems[_loc4_].arrConstraints[_loc2_].value;
         xmlItem.appendChild(xmlConstraint);
         _loc2_ = _loc2_ + 1;
      }
      _loc3_.appendChild(xmlItem);
   }
   return _loc3_;
};
var mcTimer = new Object();
var mcAvatar = new Object();
var objKeyListener = {};
var ROOT = this;
objKeyListener.onKeyDown = function()
{
};
var objFirstSelectedTemp0 = null;
var objFirstSelectedTemp1 = null;
_highquality = 2;
var strSet = "";
var blnLayout2d = false;
var blnAnimation = true;
var strPrefix = "";
var numStep = 1;
var numFirstTurnUserId = 0;
var blnFirstTurn = true;
var blnReshuffling = false;
var numStartTimerInt = 0;
var numReshuffleInt = 0;
var numFreezeInt = 0;
var numPointSystem = 1;
var arrSet = new Array();
var arrDeck = new Array();
var _aSuitArray = new Array("Error","Numbers","Circles","Bamboos","Wind","Dragon","Flower","Season","200 points","400 points","Red time","Blue time","Wand","Freeze","Shuffle");
var isFreeze = false;
var arrTiles = new Array();
var arrRemoving = new Array();
var arrColorTransform = new Array({ra:"82",rb:"0",ga:"82",gb:"9",ba:"82",bb:"34",aa:"100",ab:"0"},{ra:"86",rb:"0",ga:"86",gb:"7",ba:"86",bb:"28",aa:"100",ab:"0"},{ra:"90",rb:"0",ga:"90",gb:"5",ba:"90",bb:"22",aa:"100",ab:"0"},{ra:"94",rb:"0",ga:"94",gb:"3",ba:"94",bb:"16",aa:"100",ab:"0"},{ra:"100",rb:"0",ga:"100",gb:"0",ba:"100",bb:"0",aa:"100",ab:"0"},{ra:"100",rb:"0",ga:"100",gb:"0",ba:"100",bb:"0",aa:"100",ab:"0"},{ra:"100",rb:"0",ga:"100",gb:"0",ba:"100",bb:"0",aa:"100",ab:"0"},{ra:"100",rb:"0",ga:"100",gb:"0",ba:"100",bb:"0",aa:"100",ab:"0"});
var arrTilesDef = new Array({suit:"Numbers",name:"",cost:1,copy:4,clipName:"mon1",match:"clip",hint:"1 of numbers",value:1},{suit:"Numbers",name:"",cost:1,copy:4,clipName:"mon2",match:"clip",hint:"2 of numbers",value:2},{suit:"Numbers",name:"",cost:1,copy:4,clipName:"mon3",match:"clip",hint:"3 of numbers",value:3},{suit:"Numbers",name:"",cost:1,copy:4,clipName:"mon4",match:"clip",hint:"4 of numbers",value:4},{suit:"Numbers",name:"",cost:1,copy:4,clipName:"mon5",match:"clip",hint:"5 of numbers",value:5},{suit:"Numbers",name:"",cost:1,copy:4,clipName:"mon6",match:"clip",hint:"6 of numbers",value:6},{suit:"Numbers",name:"",cost:1,copy:4,clipName:"mon7",match:"clip",hint:"7 of numbers",value:7},{suit:"Numbers",name:"",cost:1,copy:4,clipName:"mon8",match:"clip",hint:"8 of numbers",value:8},{suit:"Numbers",name:"",cost:1,copy:4,clipName:"mon9",match:"clip",hint:"9 of numbers",value:9},{suit:"Circles",name:"",cost:2,copy:4,clipName:"tong1",match:"clip",hint:"1 of circles",value:1},{suit:"Circles",name:"",cost:2,copy:4,clipName:"tong2",match:"clip",hint:"2 of circles",value:2},{suit:"Circles",name:"",cost:2,copy:4,clipName:"tong3",match:"clip",hint:"3 of circles",value:3},{suit:"Circles",name:"",cost:2,copy:4,clipName:"tong4",match:"clip",hint:"4 of circles",value:4},{suit:"Circles",name:"",cost:2,copy:4,clipName:"tong5",match:"clip",hint:"5 of circles",value:5},{suit:"Circles",name:"",cost:2,copy:4,clipName:"tong6",match:"clip",hint:"6 of circles",value:6},{suit:"Circles",name:"",cost:2,copy:4,clipName:"tong7",match:"clip",hint:"7 of circles",value:7},{suit:"Circles",name:"",cost:2,copy:4,clipName:"tong8",match:"clip",hint:"8 of circles",value:8},{suit:"Circles",name:"",cost:2,copy:4,clipName:"tong9",match:"clip",hint:"9 of circles",value:9},{suit:"Bamboos",name:"",cost:3,copy:4,clipName:"song1",match:"clip",hint:"1 of bamboo",value:1},{suit:"Bamboos",name:"",cost:3,copy:4,clipName:"song2",match:"clip",hint:"2 of bamboo",value:2},{suit:"Bamboos",name:"",cost:3,copy:4,clipName:"song3",match:"clip",hint:"3 of bamboo",value:3},{suit:"Bamboos",name:"",cost:3,copy:4,clipName:"song4",match:"clip",hint:"4 of bamboo",value:4},{suit:"Bamboos",name:"",cost:3,copy:4,clipName:"song5",match:"clip",hint:"5 of bamboo",value:5},{suit:"Bamboos",name:"",cost:3,copy:4,clipName:"song6",match:"clip",hint:"6 of bamboo",value:6},{suit:"Bamboos",name:"",cost:3,copy:4,clipName:"song7",match:"clip",hint:"7 of bamboo",value:7},{suit:"Bamboos",name:"",cost:3,copy:4,clipName:"song8",match:"clip",hint:"8 of bamboo",value:8},{suit:"Bamboos",name:"",cost:3,copy:4,clipName:"song9",match:"clip",hint:"9 of bamboo",value:9},{suit:"Wind",name:"East",cost:4,copy:4,clipName:"east",match:"clip",hint:"Wind : East",value:1},{suit:"Wind",name:"South",cost:4,copy:4,clipName:"south",match:"clip",hint:"Wind : South",value:2},{suit:"Wind",name:"West",cost:4,copy:4,clipName:"west",match:"clip",hint:"Wind : West",value:3},{suit:"Wind",name:"North",cost:4,copy:4,clipName:"north",match:"clip",hint:"Wind : North",value:4},{suit:"Dragon",name:"Red",cost:5,copy:4,clipName:"center",match:"clip",hint:"Dragon : Red",value:1},{suit:"Dragon",name:"Green",cost:5,copy:4,clipName:"fat",match:"clip",hint:"Dragon : Green",value:2},{suit:"Dragon",name:"White",cost:5,copy:4,clipName:"bon",match:"clip",hint:"Dragon : White",value:3},{suit:"Flower",name:"Plum",cost:6,copy:1,clipName:"flower1",match:"suit",hint:"Flower : Plum",value:1},{suit:"Flower",name:"Orchid",cost:6,copy:1,clipName:"flower2",match:"suit",hint:"Flower : Orchid",value:2},{suit:"Flower",name:"Chrysanthemum",cost:6,copy:1,clipName:"flower3",match:"suit",hint:"Flower : Chrysanthemum",value:3},{suit:"Flower",name:"Bamboo",cost:6,copy:1,clipName:"flower4",match:"suit",hint:"Flower : Bamboo",value:4},{suit:"Season",name:"Spring",cost:7,copy:1,clipName:"season1",match:"suit",hint:"Season : Spring",value:1},{suit:"Season",name:"Summer",cost:7,copy:1,clipName:"season2",match:"suit",hint:"Season : Summer",value:2},{suit:"Season",name:"Autumn",cost:7,copy:1,clipName:"season3",match:"suit",hint:"Season : Autumn",value:3},{suit:"Season",name:"Winter",cost:7,copy:1,clipName:"season4",match:"suit",hint:"Season : Winter",value:4},{suit:"200 points",name:"200",cost:200,copy:4,clipName:"200 points",match:"points",hint:"Match to add 200 points to your score.",value:0},{suit:"400 points",name:"400",cost:400,copy:4,clipName:"400 points",match:"points",hint:"Match to add 400 points to your score.",value:0},{suit:"Red time",name:"25%",cost:0,copy:4,clipName:"time 25",match:"time",hint:"Match to get 25% more time for this turn.",value:0},{suit:"Blue time",name:"75%",cost:0,copy:4,clipName:"time 75",match:"time",hint:"Match to get 75% more time for this turn.",value:0},{suit:"Wand",name:"",cost:0,copy:2,clipName:"wand",match:"wand",hint:"Match this to any tile on the board to remove them both.",value:0},{suit:"Freeze",name:"",cost:0,copy:2,clipName:"freeze",match:"freeze",hint:"Click here to freeze the game and take a much needed break.",value:0},{suit:"Shuffle",name:"",cost:0,copy:2,clipName:"reshuffle",match:"shuffle",hint:"Click here to reshuffle the game.",value:0});
var numSetX = 15;
var numSetY = 8;
var numTileThickness = 6.2;
var numTileWidth = 42;
var numTileHeight = 55 - numTileThickness;
var numGridX = (g_numGameWidth - numSetX * numTileWidth) / 2;
var numGridY = 50 + (g_numGameHeight - 50 - numSetY * numTileHeight) / 2;
var numDeckX = -100;
var numDeckY = -100;
var numStepX = 3;
var numStepY = 0;
var globalSound = new Sound(this);
var objFirstSelected = new Object();
var sndMagic;
var numFreeze;
var isTimeOutOn = false;
var numPauseTimeout;
g_strGameVersion = "ver 1.1";
g_fSetGameMode("multi");
g_fInitUser();
var _nGameMode;
var _sUserName;
initialize();
