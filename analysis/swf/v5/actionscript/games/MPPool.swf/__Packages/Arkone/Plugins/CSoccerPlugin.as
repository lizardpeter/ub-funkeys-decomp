class Arkone.Plugins.CSoccerPlugin extends Arkone.Plugins.CMPGamePlugin
{
   var _bGameOverFlag;
   var _chosenCount;
   var _gameStarted;
   var _iShooseCharacter;
   var _nGameOverReason;
   var _rStage;
   var _sPostponedSelectOpp;
   var cAPI;
   var nPluginID;
   var sBID;
   var sMyHandle;
   var send2server;
   function CSoccerPlugin(app, handler, pid, bid)
   {
      super(app,handler,pid,bid);
      this.cAPI = app;
      this.sMyHandle = handler;
      this.nPluginID = pid;
      this.init();
   }
   function init(Void)
   {
      this._chosenCount = 0;
   }
   function gamePacketReceiver(xmlChild)
   {
      trace("gamePacketReceiver::" + xmlChild);
      switch(xmlChild.nodeName)
      {
         case "sp":
            if(this._rStage.blnPracticeSave)
            {
               if(xmlChild.attributes.x != undefined)
               {
                  this._rStage.resolveTime = -1;
                  this._rStage.doEnemyShot(xmlChild.attributes.x,xmlChild.attributes.y,xmlChild.attributes.z,xmlChild.attributes.p);
               }
               else if(xmlChild.attributes.x == undefined)
               {
                  this._rStage.countDown5Sec._visible = true;
                  this._rStage.countDown5Sec.gotoAndPlay(2);
               }
            }
            break;
         case "bs":
            this._rStage.Cas.nResult = xmlChild.attributes.c;
            this._rStage.Cas.nAnimType = xmlChild.attributes.m;
            this._rStage.Cas.nXPos = xmlChild.attributes.lx;
            this._rStage.Cas.nDirection = xmlChild.attributes.d;
            this._rStage.bBsReseived = true;
            break;
         case "cm":
            this._rStage.serverMoving(xmlChild);
            break;
         case "cc":
            this.parseSelected(xmlChild);
            break;
         case "oc":
            this.parseSelectedOpponent(xmlChild);
            break;
         case "nr":
            this.startNewRound();
            break;
         case "ps":
            this._rStage.serverSaidChangeScore(Number(xmlChild.attributes.s),null);
            break;
         case "os":
            this._rStage.serverSaidChangeScore(null,Number(xmlChild.attributes.s));
            break;
         case "pa":
            this._rStage.serverPlayAgain();
         default:
            return;
      }
   }
   function startGame(nTimeout)
   {
      this._rStage.oppJoined = true;
      this._rStage.gotoAndStop("introFrame");
   }
   function gameOver(sReasonCode)
   {
      this._bGameOverFlag = true;
      this._nGameOverReason = sReasonCode;
   }
   function parsePlayAgain()
   {
      this._iShooseCharacter = "";
      this._rStage.userScore = 0;
      this._rStage.opponentScore = 0;
      this._rStage.gotoAndPlay("loadingAfterReplay");
      this._rStage.frameMc.cloud_mc.gotoAndStop(1);
      this.sendReadyToGame();
      this._rStage.showWaitingMessage();
   }
   function sendMoving(_direction, _coords)
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("cm");
      _loc2_.attributes.bid = this.sBID;
      _loc2_.attributes.d = _direction;
      _loc2_.attributes.x = _coords;
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_);
   }
   function sendBallSave(_resultCode, _saveAnimation, _position, _direction)
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("bs");
      _loc2_.attributes.bid = this.sBID;
      _loc2_.attributes.c = _resultCode;
      _loc2_.attributes.m = _saveAnimation;
      _loc2_.attributes.lx = _position;
      _loc2_.attributes.d = _direction;
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_);
   }
   function sendStrikeParameter(_xParam, _yParam, _zParam, _pParam)
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("sp");
      _loc2_.attributes.bid = this.sBID;
      _loc2_.attributes.x = _xParam;
      _loc2_.attributes.y = _yParam;
      _loc2_.attributes.z = _zParam;
      _loc2_.attributes.p = _pParam;
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_);
   }
   function sendCharacterChosen(_shosenCharacter)
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("cc");
      _loc2_.attributes.bid = this.sBID;
      _loc2_.attributes.c = _shosenCharacter;
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_);
   }
   function parseSelected(_XMLToParse)
   {
      this._chosenCount = this._chosenCount + 1;
      this._iShooseCharacter = _XMLToParse.attributes.c;
   }
   function parseSelectedOpponent(_XMLToParse)
   {
      this._chosenCount = this._chosenCount + 1;
      this._rStage.serverParseSelectedOpponent(_XMLToParse,this._chosenCount);
      if(this._rStage == undefined)
      {
         this._sPostponedSelectOpp = _XMLToParse;
      }
   }
   function startNewRound()
   {
      if(this._rStage.SysMsg != undefined)
      {
         this._rStage.SysMsg.removeMovieClip();
      }
      if(!this._gameStarted)
      {
         this._rStage.gotoAndStop("loadingFrame");
         this._gameStarted = true;
         this._bGameOverFlag = false;
      }
      else
      {
         this._rStage.countDown._visible = true;
         this._rStage.countDown.gotoAndPlay(2);
      }
   }
}
