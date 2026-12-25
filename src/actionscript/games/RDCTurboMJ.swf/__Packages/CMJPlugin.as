class CMJPlugin extends CMGamePlugin
{
   function CMJPlugin()
   {
      super(this._parent);
      this.init();
   }
   function init(Void)
   {
      this._nFrameAllInitialize = 21;
      this._nGameWidth = 800;
      this._nGameHeight = 600;
      this._aSuitArray = new Array("Error", "Numbers", "Circles", "Bamboos", "Wind", "Dragon", "Flower", "Season", "200 points", "400 points", "Red time", "Blue time", "Wand", "Freeze", "Shuffle");
      this.xmlTemp = this._mcRoot.mahjongg.strPole;
   }
   function gamePacketReceiver(xmlChild)
   {
      var _loc20_ = xmlChild.toString();
      var _loc21_ = new XML();
      _loc21_.parseXML(_loc20_);
      switch(xmlChild.nodeName)
      {
         case "ts":
            this._mcRoot.fInitSetArray();
            _loc22_ = 0;
            _loc17_ = xmlChild.attributes.s.toUpperCase();
            _loc18_ = Math.floor(_loc17_.length / 5);
            for(_loc9_ = 0; _loc9_ < _loc18_; _loc9_++)
            {
               _loc6_ = _loc17_.substr(_loc9_ * 5, 5);
               _loc12_ = _loc6_.charCodeAt(0) - 65;
               _loc11_ = _loc6_.charCodeAt(1) - 65;
               _loc14_ = _loc6_.charCodeAt(2) - 65;
               _loc15_ = _loc6_.charCodeAt(3) - 65;
               _loc13_ = _loc6_.charCodeAt(4) - 65;
               _loc8_ = this.findInTilesArray(this._aSuitArray[Number(_loc15_)], Number(_loc13_));
               this._mcRoot.arrDeck[_loc8_].arrSet[0].x = _loc12_;
               this._mcRoot.arrDeck[_loc8_].arrSet[0].y = _loc11_;
               this._mcRoot.arrDeck[_loc8_].numLayer = _loc14_ + 1;
               this._mcRoot.arrSet[_loc12_][_loc11_].push(this._mcRoot.arrDeck[_loc8_]);
            }
            if(this._mcRoot.g_blnGameStarted)
            {
               this._mcRoot.fChangeLayout();
            }
            for(_loc10_ = 0; _loc10_ < this._mcRoot.arrDeck.length; _loc10_++)
            {
               this._mcRoot.arrDeck[_loc10_].used = false;
            }
            this.sendReadyToGame();
            break;
         case "pt":
            this._mcRoot.g_objUser.blnTurn = true;
            this._mcRoot.mcAvatar2.mcTimer.stopTimer();
            this._mcRoot.mcAvatar2.mcTimer.setTimer(0);
            this._mcRoot.mcTimer = this._mcRoot.mcAvatar1.mcTimer;
            this._mcRoot.mcTimer.setTimer(Number(xmlChild.attributes.t) / 1000);
            if(!this._mcRoot.mcAvatar1.turn && this._mcRoot.g_blnGameStarted)
            {
               this._mcRoot.fShowMessage("Your turn\nGO!", 1.2);
               this._mcRoot.sndTurn.start();
            }
            this._mcRoot.mcAvatar2.turn = false;
            this._mcRoot.mcAvatar1.turn = true;
            _global.setTimeout(this._mcRoot.mcTimer, "startTimer", 1500);
            this._mcRoot.mcTopBarBack.mcOfferDrawBtn.gotoAndStop("enable");
            break;
         case "ot":
            this._mcRoot.g_objUser.blnTurn = false;
            this._mcRoot.fShowTileSelected(this._mcRoot.objFirstSelected, false);
            this._mcRoot.fShowTileSelected(this._mcRoot.objFirstSelectedTemp0, false);
            this._mcRoot.fShowTileSelected(this._mcRoot.objFirstSelectedTemp1, false);
            this._mcRoot.objFirstSelected = null;
            this._mcRoot.objFirstSelectedTemp0 = null;
            this._mcRoot.objFirstSelectedTemp1 = null;
            this._mcRoot.mcAvatar1.mcTimer.stopTimer();
            this._mcRoot.mcAvatar1.mcTimer.setTimer(0);
            this._mcRoot.mcTimer = this._mcRoot.mcAvatar2.mcTimer;
            this._mcRoot.mcTimer.setTimer(Number(xmlChild.attributes.t) / 1000);
            if(!this._mcRoot.mcAvatar2.turn && this._mcRoot.g_blnGameStarted)
            {
               this._mcRoot.fShowMessage("Opponent's turn\nPlease wait.", 1.2);
               this._mcRoot.sndTurn.start();
            }
            this._mcRoot.mcAvatar1.turn = false;
            this._mcRoot.mcAvatar2.turn = true;
            _global.setTimeout(this._mcRoot.mcTimer, "startTimer", 1500);
            this._mcRoot.mcTopBarBack.mcOfferDrawBtn.gotoAndStop("disable");
            break;
         case "pi":
            this._mcRoot.mcAvatar1.setScore(Number(xmlChild.attributes.s));
            _loc19_ = Number(xmlChild.attributes.l);
            if(this._mcRoot.mcAvatar1.numLives - _loc19_ == 1)
            {
               this._mcRoot.fShowMessage("Time's up\nYou lost a life because you didn't make a match.\nOpponent's turn\nPlease wait.", 4);
            }
            this._mcRoot.mcAvatar1.numLives = _loc19_;
            break;
         case "oi":
            this._mcRoot.mcAvatar2.setScore(Number(xmlChild.attributes.s));
            this._mcRoot.mcAvatar2.numLives = Number(xmlChild.attributes.l);
            break;
         case "fr":
            this._mcRoot.fFreezeGame(Number(xmlChild.attributes.t));
            break;
         case "nm":
            this._mcRoot.fShowMessage("No more matches!", 5);
            break;
         case "tr":
            _loc16_ = new Array();
            for(_loc4_ = 0; _loc4_ < xmlChild.childNodes.length; _loc4_++)
            {
               _loc5_ = this._mcRoot.arrSet[Number(xmlChild.childNodes[_loc4_].attributes.x)][Number(xmlChild.childNodes[_loc4_].attributes.y)];
               if(_loc5_.length != null)
               {
                  for(_loc3_ = 0; _loc3_ < _loc5_.length; _loc3_++)
                  {
                     if(Number(xmlChild.childNodes[_loc4_].attributes.z) == _loc5_[_loc3_].numLayer - 1)
                     {
                        _loc16_[_loc4_] = _loc5_[_loc3_];
                     }
                  }
               }
            }
            this._mcRoot.fRemovePairOfTiles(_loc16_[0], _loc16_[1]);
            break;
         case "pa":
            if(this._mcRoot.mcGameOver != null)
            {
               this._mcRoot.mcGameOver.removeMovieClip();
               this._mcRoot.gotoAndPlay("initialize");
            }
            break;
      }
   }
   function initGame(Void)
   {
      trace("initGame");
      super.initGame();
      this._mcRoot.mcResignBtn.onRelease = mx.utils.Delegate.create(this._mcRoot, this._mcRoot.g_fClickResign);
      this._mcRoot.u_fInitGame();
      this.setModuleName("TurboMJ");
   }
   function startGame(nTimeout)
   {
      this._mcRoot.nStartCount = Math.round(nTimeout / 1000);
      if(this._mcRoot.mcGameOver != null)
      {
         this._mcRoot.mcGameOver.removeMovieClip();
      }
      this._mcRoot.gotoAndPlay("startGame");
   }
   function gameOver(nReasonCode, sShowButtons)
   {
      trace("gameOver called");
      this._mcRoot.g_fGameOver(nReasonCode, sShowButtons);
      this._mcRoot.fGameOver;
   }
   function opponentJoin(opName)
   {
      this.setPlayersNames(this._sUserName, opName);
   }
   function setPlayersNames(name0, name1)
   {
   }
   function findInTilesArray(suit, value) /*: 5 4 3 */
   {
      for(var _loc2_ = 0; _loc2_ < this._mcRoot.arrDeck.length; _loc2_++)
      {
         if(this._mcRoot.arrDeck[_loc2_].suit == suit && this._mcRoot.arrDeck[_loc2_].value == value && !this._mcRoot.arrDeck[_loc2_].used)
         {
            this._mcRoot.arrDeck[_loc2_].used = true;
            return _loc2_;
         }
      }
      trace("return nothing::" + suit + "--" + value);
   }
   function opponentOfferDraw(sFrame)
   {
      super.opponentOfferDraw(sFrame);
      if(sFrame == "offerdrawdenied")
      {
         this._mcRoot.g_blnPlayEnable = true;
      }
   }
}
