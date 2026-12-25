class Arkone.Plugins.CMJonggPlugin extends Arkone.Plugins.CMPGamePlugin
{
   var _aSuitArray;
   var _nBoardId;
   var _rStage;
   var accept;
   var sBID;
   var send2server;
   var xmlTemp;
   var arrTemp = new Array();
   function CMJonggPlugin(app, handler, pid, bid)
   {
      super(app,handler,pid,bid);
      CLogger.trace("...  initPlugin");
      this.init();
   }
   function init(Void)
   {
      this.xmlTemp = new XML();
      this._nBoardId = this.sBID;
      this._aSuitArray = new Array("Error","Numbers","Circles","Bamboos","Wind","Dragon","Flower","Season","200 points","400 points","Red time","Blue time","Wand","Freeze","Shuffle");
   }
   function gamePacketReceiver(xmlChild)
   {
      var _loc8_;
      var _loc7_;
      var _loc4_;
      var _loc5_;
      var _loc3_;
      switch(xmlChild.nodeName)
      {
         case "ts":
            this.xmlTemp = xmlChild;
            if(this._rStage.mahjongg.isInGame)
            {
               _global.setTimeout(this._rStage,"recreatePole",2000);
               this._rStage.SHUFFLELOCKED = true;
            }
            break;
         case "pt":
            this._nBoardId = this.sBID;
            this._rStage.g_objUser.blnTurn = true;
            this._rStage.mcAvatar2.mcTimer.stopTimer();
            this._rStage.mcAvatar2.mcTimer.setTimer(0);
            this._rStage.mcTimer = this._rStage.mcAvatar1.mcTimer;
            this._rStage.mcTimer.setTimer(Number(xmlChild.attributes.t) / 1000);
            if(!this._rStage.mcAvatar1.turn && this._rStage.g_blnGameStarted)
            {
               this._rStage.fShowMessage("Your turn\nGO!",1.2);
               this._rStage.sndTurn.start();
               this._rStage.mcAvatar1.mcHead.mcHead.gotoAndStop(1);
               this._rStage.mcAvatar2.mcHead.mcHead.gotoAndStop(2);
            }
            this._rStage.mcAvatar2.turn = false;
            this._rStage.mcAvatar1.turn = true;
            _global.setTimeout(this._rStage.mcTimer,"startTimer",1500);
            break;
         case "ot":
            this._nBoardId = this.sBID;
            CLogger.trace("!!!!!!!!!!!!!!!!!! " + this.sBID + "     " + this._nBoardId);
            this._rStage.g_objUser.blnTurn = false;
            this._rStage.fShowTileSelected(this._rStage.objFirstSelected,false);
            this._rStage.fShowTileSelected(this._rStage.objFirstSelectedTemp0,false);
            this._rStage.fShowTileSelected(this._rStage.objFirstSelectedTemp1,false);
            this._rStage.objFirstSelected = null;
            this._rStage.objFirstSelectedTemp0 = null;
            this._rStage.objFirstSelectedTemp1 = null;
            this._rStage.mcAvatar1.mcTimer.stopTimer();
            this._rStage.mcAvatar1.mcTimer.setTimer(0);
            this._rStage.mcTimer = this._rStage.mcAvatar2.mcTimer;
            this._rStage.mcTimer.setTimer(Number(xmlChild.attributes.t) / 1000);
            if(!this._rStage.mcAvatar2.turn && this._rStage.g_blnGameStarted)
            {
               this._rStage.fShowMessage("Opponent\'s turn\nPlease wait.",1.2);
               this._rStage.mcAvatar1.mcHead.mcHead.gotoAndStop(2);
               this._rStage.mcAvatar2.mcHead.mcHead.gotoAndStop(1);
               this._rStage.sndTurn.start();
            }
            this._rStage.mcAvatar1.turn = false;
            this._rStage.mcAvatar2.turn = true;
            _global.setTimeout(this._rStage.mcTimer,"startTimer",1500);
            break;
         case "pi":
            this._rStage.mcAvatar1.setScore(Number(xmlChild.attributes.s));
            _loc8_ = Number(xmlChild.attributes.l);
            if(this._rStage.mcAvatar1.numLives - _loc8_ == 1)
            {
               this._rStage.showAlert("Time\'s up\nYou lost a life because you didn\'t make a match.\nOpponent\'s turn\nPlease wait.",4);
               this._rStage.mcAvatar1.mcLives.gotoAndStop(_loc8_);
            }
            this._rStage.mcAvatar1.numLives = _loc8_;
            break;
         case "oi":
            this._rStage.mcAvatar2.setScore(Number(xmlChild.attributes.s));
            this._rStage.mcAvatar2.numLives = Number(xmlChild.attributes.l);
            this._rStage.mcAvatar2.mcLives.gotoAndStop(this._rStage.mcAvatar2.numLives);
            break;
         case "fr":
            this._rStage.fFreezeGame(Number(xmlChild.attributes.t));
            break;
         case "nm":
            this._rStage.showAlert("No more matches!",5);
            break;
         case "tr":
            _loc7_ = new Array();
            _loc4_ = 0;
            while(_loc4_ < xmlChild.childNodes.length)
            {
               _loc5_ = this._rStage.arrSet[Number(xmlChild.childNodes[_loc4_].attributes.x)][Number(xmlChild.childNodes[_loc4_].attributes.y)];
               if(_loc5_.length != null)
               {
                  _loc3_ = 0;
                  while(_loc3_ < _loc5_.length)
                  {
                     if(Number(xmlChild.childNodes[_loc4_].attributes.z) == _loc5_[_loc3_].numLayer - 1)
                     {
                        _loc7_[_loc4_] = _loc5_[_loc3_];
                     }
                     _loc3_ = _loc3_ + 1;
                  }
               }
               _loc4_ = _loc4_ + 1;
            }
            this._rStage.fRemovePairOfTiles(_loc7_[0],_loc7_[1]);
            break;
         case "pa":
            CLogger.trace("recieve PLAY AGAIN " + this._rStage.arrTiles.length + " stage >>>>>> " + this._rStage.fRemoveAllTiles);
            this._rStage.reinit();
            this._rStage.blnUserLeave = false;
         default:
            return;
      }
   }
   function sendXML($xmlNode)
   {
      this.send2server($xmlNode);
   }
   function receiveXML($xml)
   {
      this.accept($xml);
   }
   function initGame(Void)
   {
      super.initGame();
      this._rStage.u_fInitGame();
   }
   function startGame(nTimeout)
   {
      this._rStage.nStartCount = Math.round(nTimeout / 1000);
      if(this._rStage.mcGameOver != null)
      {
         this._rStage.mcGameOver.removeMovieClip();
      }
      this._rStage.gotoAndPlay("startGame");
   }
   function gameOver(nReasonCode, sShowButtons)
   {
      if(nReasonCode == 5)
      {
         this._rStage.fShowMessage("Good Game");
      }
      _global.setTimeout(this._rStage,"callGameOver",4000,nReasonCode);
      this._rStage.blnUserLeave = true;
   }
   function opponentJoin(opName)
   {
      var _loc2_ = this._rStage.rApp.getUser().login;
      this.setPlayersNames(_loc2_,opName);
   }
   function setPlayersNames(name0, name1)
   {
      this._rStage.mcAvatar1.setPlayerName(name0);
      this._rStage.mcAvatar2.setPlayerName(name1);
   }
   function CloseModule()
   {
   }
   function opponentOfferDraw(sFrame)
   {
      if(sFrame == "offerdrawdenied")
      {
         this._rStage.g_blnPlayEnable = true;
      }
   }
}
