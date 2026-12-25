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
   g_fSendToCSA("<gameinitialized width=\"" + g_numGameWidth + "\" height=\"" + g_numGameHeight + "\" backcolor=\"" + g_numBackColor + "\" gamemode=\"" + g_fGetGameMode() + "\"/>");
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
   var _loc2_ = a_strColor;
   var _loc1_ = _loc2_.substr(4,2) + _loc2_.substr(2,2) + _loc2_.substr(0,2);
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
         if(g_numConnId == -1)
         {
            g_numConnId = a_numId;
            g_lcDebug.close();
            var blnConnect = g_lcDebug.connect("game" + g_numConnId);
            g_lvlScoreBoard.numConnId = g_numConnId;
         }
      };
      var blnConnect = g_lcDebug.connect("game");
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
   var _loc1_ = a_clip;
   _loc1_.mcBack._xscale = 100 * g_numGameWidth / 680;
   _loc1_.mcBack._yscale = 100 * g_numGameHeight / 430;
   _loc1_._x = 150 + g_numGameWidth / 2;
   _loc1_._y = g_numGameHeight / 2;
}
function g_fSearchInArray(a_array, a_element)
{
   var _loc2_ = a_array;
   var _loc3_ = a_element;
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      if(_loc2_[_loc1_] == _loc3_)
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
   var _loc1_ = newval;
   var _loc2_;
   if(_loc1_ != "")
   {
      _loc2_ = new XML();
      _loc2_.parseXML(_loc1_);
      if(_loc2_.status == 0)
      {
         g_fSendToCSA(_loc1_);
      }
   }
   return _loc1_;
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
function g_fSendToCSA(a_strPacket)
{
   var _loc1_;
   if(a_strPacket != undefined)
   {
      _loc1_ = "<gameactions>" + a_strPacket + "</gameactions>";
      if(g_blnDebug)
      {
         g_lcDebug.send("stend","fReceivePacketFromFlash",_loc1_,g_numConnId);
      }
      else
      {
         fscommand("SendCommand",_loc1_);
      }
   }
}
function g_fSendToServer(a_strPacket)
{
   var _loc1_;
   if(!(a_strPacket == undefined || g_blnPracticeGame))
   {
      _loc1_ = "<gamesend>" + a_strPacket + "</gamesend>";
      g_fSendToCSA(_loc1_);
   }
}
function g_fSendStep(a_strPacket)
{
   var _loc3_;
   var _loc2_;
   var _loc1_;
   if(a_strPacket != undefined)
   {
      _loc3_ = a_strPacket;
      _loc2_ = new XML(_loc3_);
      _loc1_ = 0;
      while(_loc1_ < _loc2_.childNodes.length)
      {
         _loc2_.childNodes[_loc1_].attributes.userid = String(g_objUser.numUserId);
         _loc1_ = _loc1_ + 1;
      }
      _loc3_ = _loc2_.toString();
      _loc3_ = "<agmstep>" + _loc3_ + "</agmstep>";
      g_fSendToServer(_loc3_);
   }
}
function g_fReceiveFromCSA()
{
   if(strXMLReceive == undefined || strXMLReceive == "")
   {
      return undefined;
   }
   g_arrXMLReceived.push(strXMLReceive);
   strXMLReceive = "";
   g_fSendReadyToCSA();
}
function g_fSendReadyToCSA()
{
   clearInterval(readyForReceiveInt);
   g_fSendToCSA("<readyforreceive/>");
   readyForReceiveInt = setInterval(g_fSendReadyToCSA,5000);
}
function g_fParseReceivedXML()
{
   if(g_arrXMLReceived.length == 0)
   {
      return undefined;
   }
   var xmlNextPacket = new XML(g_arrXMLReceived.shift());
   if(xmlNextPacket.status != 0)
   {
      return undefined;
   }
   var i = 0;
   while(i < xmlNextPacket.childNodes.length)
   {
      if(xmlNextPacket.childNodes[i].nodeName.toLowerCase() == "gameactions")
      {
         var j = 0;
         while(j < xmlNextPacket.childNodes[i].childNodes.length)
         {
            var xmlChild = xmlNextPacket.childNodes[i].childNodes[j];
            var strPacketsName = xmlChild.nodeName.toLowerCase();
            if(g_fSearchInArray(g_arrStdPacketsFromCSA,strPacketsName) >= 0)
            {
               var theFunction = eval("g_fXML" + strPacketsName);
               var arrParams = new Array();
               arrParams.push(xmlChild);
               theFunction.apply(null,arrParams);
            }
            else
            {
               g_fUnknownXMLPacket(xmlChild);
            }
            j++;
         }
      }
      else
      {
         g_fUnknownXMLPacket(xmlChild);
      }
      i++;
   }
}
function g_fUnknownXMLPacket(a_xmlPacket)
{
   if(g_fGetDebug)
   {
      if(mcUnknownPacket == undefined)
      {
         attachMovie("mcUnknownPacket","mcUnknownPacket",g_numMsgDepth + 1);
      }
      g_fCenter(mcUnknownPacket);
      mcUnknownPacket.txtPacket.text = a_xmlPacket;
   }
}
function g_fXMLAgmStartGame(a_xmlPacket)
{
   var _loc2_ = a_xmlPacket;
   g_fStopGameStepExecute();
   g_arrGameSteps.splice(0);
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.childNodes.length)
   {
      if(_loc2_.childNodes[_loc1_].nodeName.toLowerCase() === "startgamesituation")
      {
         if(!g_blnRestoreGame && !g_blnAllReady)
         {
            g_fXMLStartGameSituation(_loc2_.childNodes[_loc1_]);
            u_fInitGame();
            gotoAndStop("syncronize");
            play();
         }
      }
      _loc1_ = _loc1_ + 1;
   }
}
function g_fXMLAgmRestoreGame(a_xmlPacket)
{
   g_blnRestoreGame = true;
   var _loc3_ = 0;
   var _loc2_;
   var _loc1_;
   while(_loc3_ < a_xmlPacket.childNodes.length)
   {
      if(a_xmlPacket.childNodes[_loc3_].nodeName.toLowerCase() == "access")
      {
         _loc2_ = 0;
         while(_loc2_ < a_xmlPacket.childNodes[_loc3_].childNodes.length)
         {
            _loc1_ = a_xmlPacket.childNodes[_loc3_].childNodes[_loc2_];
            if(_loc1_.nodeName.toLowerCase() == "startgamesituation")
            {
               g_fXMLStartGameSituation(_loc1_);
               u_fInitGame();
            }
            else
            {
               g_arrGameSteps.push(_loc1_);
            }
            _loc2_ = _loc2_ + 1;
         }
      }
      _loc3_ = _loc3_ + 1;
   }
   gotoAndStop("syncronize");
   play();
}
function g_fXMLGameInitialize(a_xmlPacket)
{
   var _loc1_ = a_xmlPacket;
   if(!g_blnInitialized)
   {
      g_objUser.numUserId = Number(_loc1_.attributes.userid);
      g_objUser.numChairId = Number(_loc1_.attributes.chairid);
      g_objUser.numAvatarId = Number(_loc1_.attributes.avatarid);
      g_objUser.strUserName = String(_loc1_.attributes.username);
      gotoAndStop("initialize");
   }
}
function g_fXMLStandAlone(a_xmlPacket)
{
   g_blnPracticeGame = true;
   g_objUser.blnActive = true;
   if(mcAvatar != undefined)
   {
      mcAvatar.setPlayerId(g_objUser.numUserId);
      mcAvatar.setPlayerName(g_objUser.strUserName);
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
   var _loc3_;
   while(_loc1_ < a_xmlPacket.childNodes.length)
   {
      if(a_xmlPacket.childNodes[_loc1_].nodeName.toLowerCase() == "item")
      {
         _loc2_ = a_xmlPacket.childNodes[_loc1_];
         var strName = _loc2_.attributes.name.toLowerCase();
         _loc3_ = _loc2_.attributes.value;
         var strModifier = axmlItem.attributes.modifier;
         switch(strName)
         {
            case "time limit":
               g_numGameTime = Number(_loc3_) * 60;
               mcTimer.setTimer(g_numGameTime);
               break;
            case "game number":
               if(strModifier == "normal")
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
   var _loc3_ = a_xmlPacket;
   g_strGameType = String(_loc3_.attributes.gametype);
   var xmlGameInfo = new XML();
   var _loc2_ = 0;
   var _loc1_;
   while(_loc2_ < _loc3_.childNodes.length)
   {
      switch(_loc3_.childNodes[_loc2_].nodeName.toLowerCase())
      {
         case "gameinfo":
            xmlGameInfo = _loc3_.childNodes[_loc2_];
            break;
         case "gamers":
            _loc1_ = 0;
            while(_loc1_ < _loc3_.childNodes[_loc2_].childNodes.length)
            {
               if(_loc3_.childNodes[_loc2_].childNodes[_loc1_].nodeName.toLowerCase() == "gamer")
               {
                  g_fXMLGamer(_loc3_.childNodes[_loc2_].childNodes[_loc1_],_loc1_ + 1);
               }
               _loc1_ = _loc1_ + 1;
            }
      }
      _loc2_ = _loc2_ + 1;
   }
   u_fXMLGameInfo(xmlGameInfo);
}
function g_fXMLGamer(a_xmlPacket, a_numPlayer)
{
   var objPlayer = eval("g_objPlayer" + String(a_numPlayer));
   objPlayer.numUserId = Number(a_xmlPacket.attributes.userid);
   if(objPlayer.numUserId == g_objUser.numUserId)
   {
      g_objUser = eval("g_objPlayer" + String(a_numPlayer));
      g_objUser.blnActive = true;
   }
   objPlayer.strUserName = String(a_xmlPacket.attributes.username);
   objPlayer.numAvatarId = Number(a_xmlPacket.attributes.avatarid);
   objPlayer.numChairId = Number(a_xmlPacket.attributes.chairid);
   var objAvatar;
   if(g_fGetGameMode() == "multi")
   {
      objAvatar = eval("mcAvatar" + String(a_numPlayer));
   }
   else if(objPlayer.numUserId == g_objUser.numUserId)
   {
      objAvatar = mcAvatar;
   }
   if(objAvatar != undefined)
   {
      objAvatar.setPlayerId(objPlayer.numUserId);
      objAvatar.setPlayerName(objPlayer.strUserName);
      if(objPlayer.numAvatarId > 0 && g_fGetFlashVersion() > 5)
      {
         objAvatar.loadAvatar(objPlayer.numAvatarId + ".jpg");
      }
   }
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
   var _loc2_ = a_xmlPacket;
   var _loc1_;
   if(_loc2_.childNodes.length != 0)
   {
      _loc1_ = 0;
      while(_loc1_ < _loc2_.childNodes.length)
      {
         g_arrGameSteps.push(_loc2_.childNodes[_loc1_]);
         _loc1_ = _loc1_ + 1;
      }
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
function g_fXMLGamerStatusNotify(a_xmlPacket)
{
   var _loc2_ = a_xmlPacket;
   var _loc1_ = Number(_loc2_.attributes.userid);
   var strNewStatus = String(_loc2_.attributes.gamerstatus).toLowerCase();
   var _loc3_;
   switch(strNewStatus)
   {
      case "disconnect":
         if(_loc1_ != g_objUser.numUserId)
         {
            g_numDisconnectStartAt = Math.floor(getTimer() / 1000);
            g_numDisconnectTimer = Number(_loc2_.attributes.timeout) * 60;
            g_lvlScoreBoard.numDisconnectStart = 0;
            g_lvlScoreBoard.numDisconnectTimer = g_numDisconnectTimer;
            if(g_fGetGameMode() == "multi")
            {
               mcTimer.stopTimer();
               g_blnPlayEnable = false;
               if(!g_lvlScoreBoard._visible)
               {
                  if(g_objPlayer1.numUserId == _loc1_)
                  {
                     _loc3_ = new XML("<gamerstate userid=\"" + g_objPlayer1.numUserId + "\" username=\"" + g_objPlayer1.strUserName + "\" avatarid=\"" + g_objPlayer1.numAvatarId + "\" score=\"\" state=\"disconnect\" answer=\"\"/>");
                     g_lvlScoreBoard.fChangePlayerState(_loc3_.firstChild);
                     _loc3_ = new XML("<gamerstate userid=\"" + g_objPlayer2.numUserId + "\" username=\"" + g_objPlayer2.strUserName + "\" avatarid=\"" + g_objPlayer2.numAvatarId + "\" score=\"\" state=\"stillplaying\" answer=\"\"/>");
                     g_lvlScoreBoard.fChangePlayerState(_loc3_.firstChild);
                  }
                  else if(g_objPlayer2.numUserId == _loc1_)
                  {
                     _loc3_ = new XML("<gamerstate userid=\"" + g_objPlayer1.numUserId + "\" username=\"" + g_objPlayer1.strUserName + "\" avatarid=\"" + g_objPlayer1.numAvatarId + "\" score=\"\" state=\"stillplaying\" answer=\"\"/>");
                     g_lvlScoreBoard.fChangePlayerState(_loc3_.firstChild);
                     _loc3_ = new XML("<gamerstate userid=\"" + g_objPlayer2.numUserId + "\" username=\"" + g_objPlayer2.strUserName + "\" avatarid=\"" + g_objPlayer2.numAvatarId + "\" score=\"\" state=\"disconnect\" answer=\"\"/>");
                     g_lvlScoreBoard.fChangePlayerState(_loc3_.firstChild);
                  }
                  g_fShowScoreBoard();
               }
            }
            g_lvlScoreBoard.strXMLReceive = _loc2_.toString();
         }
         return;
      case "stillplaying":
         g_lvlScoreBoard.strXMLReceive = _loc2_.toString();
         if(_loc1_ != g_objUser.numUserId)
         {
            g_numDisconnectStartAt = 0;
            g_numDisconnectTimer = 0;
         }
         else if(g_fGetGameMode() == "multi")
         {
            if(!(g_lvlScoreBoard.mcPlayerL.userID != _loc1_ && g_lvlScoreBoard.mcPlayerL.state == "disconnect" || g_lvlScoreBoard.mcPlayerR.userID != _loc1_ && g_lvlScoreBoard.mcPlayerR.state == "disconnect"))
            {
               g_fHideScoreBoard();
               if(!g_blnRestoreGame)
               {
                  mcTimer.startTimer();
                  g_blnPlayEnable = g_objUser.blnActive;
               }
            }
         }
         return;
      default:
         g_numDisconnectStartAt = 0;
         g_numDisconnectTimer = 0;
         g_lvlScoreBoard.strXMLReceive = _loc2_.toString();
         return;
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
function g_fGameOver(a_winnerid, a_reason)
{
   var _loc3_ = this;
   if(!g_blnGameOver)
   {
      u_fGameOver(a_winnerid,a_reason);
      mcTimer.stopTimer();
      g_blnPlayEnable = false;
      g_blnGameOver = true;
      _root.xmlGameEnd = new XML();
      if(g_blnStandAloneGame)
      {
         if(freeplayid != undefined)
         {
            var numScore = mcAvatar.getScore();
            numScore = numScore != undefined ? numScore : 0;
            _root.xmlGameEnd.onLoad = function(success)
            {
               var _loc3_ = this;
               var _loc1_;
               var _loc2_;
               if(success)
               {
                  _loc1_ = 0;
                  while(_loc1_ < _loc3_.childNodes.length)
                  {
                     if(_loc3_.childNodes[_loc1_].nodeName.toLowerCase() == "gameend")
                     {
                        _loc2_ = 0;
                        while(_loc2_ < _loc3_.childNodes[_loc1_].childNodes.length)
                        {
                           if(_loc3_.childNodes[_loc1_].childNodes[_loc2_].nodeName.toLowerCase() == "game")
                           {
                              _root.endURL = _loc3_.childNodes[_loc1_].childNodes[_loc2_].attributes.url;
                              _root.affiliateId = _loc3_.childNodes[_loc1_].childNodes[_loc2_].attributes.affiliate;
                              _loc1_ = _loc3_.childNodes.length;
                              _loc2_ = _loc3_.childNodes[_loc1_].childNodes.length;
                           }
                           _loc2_ = _loc2_ + 1;
                        }
                     }
                     _loc1_ = _loc1_ + 1;
                  }
                  _root.g_fLoadGameEnd();
                  delete _loc3_.onLoad;
               }
            };
            _root.xmlGameEnd.load("http://freeplay.gamedek.com/gameend.aspx?freePlayID=" + freeplayid + "&score=" + numScore);
         }
         else
         {
            trace("g_fLoadGameEnd");
            g_fLoadGameEnd();
         }
      }
      else if(g_blnPracticeGame)
      {
         g_fShowGameOverMessage();
      }
      else
      {
         g_fSendPlayerScore();
         if(a_reason != undefined && a_reason != "")
         {
            g_fSendStep("<gameovermsg reason=\"" + a_reason + "\"/>");
         }
         var strGameOver = "<gameover";
         if(a_winnerid != undefined && a_winnerid != 0)
         {
            strGameOver += " winnerid=\"" + a_winnerid + "\"";
         }
         strGameOver += "/>";
         g_fSendStep(strGameOver);
      }
   }
}
function g_fSendPlayerScore()
{
   var _loc1_ = 0;
   if(g_fGetGameMode() == "multi")
   {
      _loc1_ = g_objUser.numUserId != g_objPlayer1.numUserId ? mcAvatar2.getScore() : mcAvatar1.getScore();
   }
   else
   {
      _loc1_ = mcAvatar.getScore();
   }
   g_fSendStep("<playerscore score=\"" + _loc1_ + "\"/>");
}
function g_fShowGameOverMessage()
{
   if(mcGameOver == undefined)
   {
      attachMovie("mcGameOver","mcGameOver",g_numMsgDepth);
      g_fCenter(mcGameOver);
   }
   mcGameOver.grGameOver._visible = true;
   mcGameOver.txtMessage._visible = false;
}
function g_fSendTimerState()
{
   if(g_blnPlayEnable && !g_blnGameOver)
   {
      g_fSendStep("<timerstate timer=\"" + mcTimer.getTimer() + "\"/>");
   }
}
function g_fClickResign()
{
   if(g_blnGameOver || !g_blnGameStarted || g_lvlScoreBoard._visible)
   {
      return undefined;
   }
   sndClick.start();
   if(mcResign == undefined)
   {
      attachMovie("mcResign","mcResign",g_numMsgDepth);
      g_fCenter(mcResign);
   }
   if(g_objUser.blnActive)
   {
      mcResign.gotoAndStop("resign");
   }
   else
   {
      mcResign.gotoAndStop("stopWatching");
   }
}
function g_fClickResignYes()
{
   sndClick.start();
   mcTimer.stopTimer();
   var _loc1_;
   if(g_blnStandAloneGame)
   {
      g_fGameOver(g_objUser.numUserId,"resign");
   }
   else if(g_blnPracticeGame)
   {
      g_blnPracticeGame = false;
      g_fGameFinished();
   }
   else
   {
      _loc1_ = 0;
      if(g_fGetGameMode() == "multi")
      {
         _loc1_ = g_objUser.numUserId != g_objPlayer1.numUserId ? g_objPlayer1.numUserId : g_objPlayer2.numUserId;
      }
      g_fGameOver(_loc1_,"resign");
   }
}
function g_fClickResignNo()
{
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
function g_fXMLGameOver(a_xmlPacket)
{
   if(g_fGetGameMode() != "multi")
   {
      return undefined;
   }
   mcTimer.stopTimer();
   g_blnPlayEnable = false;
   g_blnGameOver = true;
   var numWinnerId = Number(a_xmlPacket.attributes.winnerid);
}
function g_fXMLGameOverMsg(a_xmlPacket)
{
   var _loc2_ = Number(a_xmlPacket.attributes.userid);
   var _loc1_;
   if(!(g_fGetGameMode() == "single" && _loc2_ != g_objUser.numUserId))
   {
      mcTimer.stopTimer();
      g_blnPlayEnable = false;
      g_blnGameOver = true;
      _loc1_ = String(a_xmlPacket.attributes.reason);
      if(g_lvlScoreBoard._visible == false && g_blnRestoreGame == false)
      {
         g_fStopGameStepExecute();
         if(mcGameOver == undefined)
         {
            attachMovie("mcGameOver","mcGameOver",g_numMsgDepth);
            g_fCenter(mcGameOver);
         }
         if(_loc1_.toLowerCase() == "resign")
         {
            if(_loc2_ != g_objUser.numUserId && g_objUser.blnActive)
            {
               mcGameOver.grGameOver._visible = false;
               mcGameOver.txtMessage.text = "YOUR OPPONENT HAS RESIGNED";
               mcGameOver.txtMessage._y = (- mcGameOver.txtMessage.textHeight) / 2;
            }
            else
            {
               mcGameOver.grGameOver._visible = true;
               mcGameOver.txtMessage._visible = false;
            }
         }
         else if(_loc1_ != "")
         {
            mcGameOver.grGameOver._visible = false;
            mcGameOver.txtMessage.text = _loc1_;
            mcGameOver.txtMessage._y = (- mcGameOver.txtMessage.textHeight) / 2;
         }
         else
         {
            mcGameOver.grGameOver._visible = true;
            mcGameOver.txtMessage._visible = false;
         }
      }
   }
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
function g_fLoadGameEnd()
{
   mcResign.removeMovieClip();
   mcGameOver.removeMovieClip();
   if(mcGameEnd != undefined)
   {
      mcGameEnd.removeMovieClip();
   }
   createEmptyMovieClip("mcGameEnd",g_numMsgDepth + 100);
   createEmptyMovieClip("mcGameEndBack",g_numMsgDepth + 99);
   with(mcGameEndBack)
   {
      var backColor = 0;
      beginFill(backColor,100);
      lineStyle(1,backColor,100);
      moveTo(0,0);
      lineTo(g_numGameWidth,0);
      lineTo(g_numGameWidth,g_numGameHeight);
      lineTo(0,g_numGameHeight);
      lineTo(0,0);
      endFill();
   }
   if(freeplayid != undefined)
   {
      downloadURL += affiliateId;
   }
   loadEndGameInt = setInterval(g_fCheckGameEndLoading,50);
   loadMovie(endURL,mcGameEnd);
}
function g_fCheckGameEndLoading()
{
   var _loc2_;
   var _loc1_;
   if(mcGameEnd == undefined)
   {
      clearInterval(loadEndGameInt);
   }
   else if(mcGameEnd.getBytesLoaded() >= mcGameEnd.getBytesTotal())
   {
      if(mcGameEnd._width > 0 && mcGameEnd._height > 0)
      {
         clearInterval(loadEndGameInt);
         if(mcGameEnd._width > g_numGameWidth || mcGameEnd._height > g_numGameHeight)
         {
            _loc2_ = g_numGameWidth / mcGameEnd._width;
            _loc1_ = g_numGameHeight / mcGameEnd._height;
            mcGameEnd._xscale = mcGameEnd._yscale = 100 * Math.min(_loc2_,_loc1_);
         }
         mcGameEnd._x = (g_numGameWidth - mcGameEnd._width) / 2;
         mcGameEnd._y = (g_numGameHeight - mcGameEnd._height) / 2;
      }
   }
}
function getAffiliateId()
{
   return affiliateId;
}
function getPlayerScore()
{
   return mcAvatar.getScore();
}
function playAgain()
{
   if(mcGameEnd != undefined)
   {
      mcGameEnd.removeMovieClip();
   }
   u_fRemoveGameClips();
   g_blnPlayEnable = false;
   g_blnGameOver = false;
   g_blnGameStarted = false;
   gotoAndStop("initialize");
}
function downloadStandAlone()
{
   getURL(downloadURL,"_blank");
}
stop();
fscommand("showmenu","false");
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
var g_blnStandAloneGame = false;
var g_blnDisconnected = false;
var g_blnDebug = false;
var g_numConnId = -1;
var g_numGameWidth = 640;
var g_numGameHeight = 480;
var g_numBackColor = 0;
var g_numRandomSeed = 0;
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
var strXMLReceive = "";
createEmptyMovieClip("mcSBGExecuter",10000001);
mcSBGExecuter.onEnterFrame = function()
{
   if(strXMLReceive != "")
   {
      g_fReceiveFromCSA();
   }
   if(g_arrXMLReceived.length > 0)
   {
      g_fParseReceivedXML();
   }
   if(g_blnStepExecute && g_arrGameSteps.length > 0)
   {
      g_fExecuteGameStep();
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
   var _loc1_ = a_type;
   var _loc2_ = a_name;
   var _loc3_ = this;
   if(!(_loc1_ == undefined || _loc1_ != "checkbox" && _loc1_ != "combobox" && _loc1_ != "randomseed" && _loc1_ != "integernumeric"))
   {
      if(_loc3_.arrItems[_loc2_] == undefined)
      {
         _loc3_.arrItems[_loc2_] = new Object({name:_loc2_,type:_loc1_,value:a_value,modifier:a_modifier,arrConstraints:a_arrConstraints.slice(0)});
      }
      else
      {
         _loc3_.changeItem(_loc2_,a_value,_loc1_,a_modifier,a_arrConstraints);
      }
   }
};
g_objSAOptions.changeItem = function(a_name, a_value, a_type, a_modifier, a_arrConstraints)
{
   var _loc1_ = a_name;
   var _loc2_ = a_type;
   var _loc3_ = this;
   if(!(_loc1_ == undefined || _loc1_ == "" || _loc2_ == undefined || _loc2_ != "checkbox" && _loc2_ != "combobox" && _loc2_ != "randomseed" && _loc2_ != "integernumeric"))
   {
      _loc3_.arrItems[_loc1_].type = _loc2_;
      _loc3_.arrItems[_loc1_].value = a_value;
      _loc3_.arrItems[_loc1_].modifier = a_modifier;
      _loc3_.arrItems[_loc1_].arrConstraints = a_arrConstraints.splice(0);
   }
};
g_objSAOptions.removeItem = function(a_name)
{
   var _loc1_ = a_name;
   if(!(_loc1_ == undefined || _loc1_ == "" || this.arrItems[_loc1_] == undefined))
   {
      delete this.arrItems[_loc1_];
   }
};
g_objSAOptions.getOptions = function()
{
   var _loc2_ = this;
   var _loc3_ = new XML("<practiceoptions/>").firstChild;
   var _loc1_;
   for(var item in _loc2_.arrItems)
   {
      xmlItem = new XML("<item/>").firstChild;
      xmlItem.attributes.name = _loc2_.arrItems[item].name;
      xmlItem.attributes.value = _loc2_.arrItems[item].value;
      xmlItem.attributes.type = _loc2_.arrItems[item].type;
      xmlItem.attributes.modifier = _loc2_.arrItems[item].modifier;
      _loc1_ = 0;
      while(_loc1_ < _loc2_.arrItems[item].arrConstraints.length)
      {
         xmlConstraint = new XML("<constraint/>").firstChild;
         xmlConstraint.attributes.name = _loc2_.arrItems[item].arrConstraints[_loc1_].name;
         xmlConstraint.attributes.value = _loc2_.arrItems[item].arrConstraints[_loc1_].value;
         xmlItem.appendChild(xmlConstraint);
         _loc1_ = _loc1_ + 1;
      }
      _loc3_.appendChild(xmlItem);
   }
   return _loc3_;
};
g_fSetGameMode("single");
g_fSendToCSA(g_arrStdAnswersToCSA.gameloaded.toString());
g_fInitUser();
System.security.allowDomain("http://freeplay.gamedek.com/");
g_blnStandAloneGame = true;
g_blnPracticeGame = true;
endURL = "http://freeplay.gamedek.com/game_ends/ending_unknown.swf";
downloadURL = "http://www.gamedek.com/?aff=";
affiliateId = 0;
if(freeplayid == undefined)
{
   loadVariables("config.txt",_root);
   trace(endURL);
}
playAgain();
