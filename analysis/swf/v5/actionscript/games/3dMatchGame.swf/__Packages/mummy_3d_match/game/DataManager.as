class mummy_3d_match.game.DataManager
{
   var _aLevelContainer;
   var _aPieceLayers;
   var _aPieceMatrix;
   var _bAllowClick;
   var _bGameOn;
   var _bLockMouseOnAnimate;
   var _bPauseGame;
   var _bXmlLoaded;
   var _mcBoard;
   var _nFinalLevel;
   var _nGameScore;
   var _nLevel;
   var _nMaxCols;
   var _nMaxLayers;
   var _nMaxRows;
   var _nMaxTimer;
   var _nMovingPieces;
   var _nPointVal;
   var _nTotalMatchables;
   var _nXOffset;
   var _nYOffset;
   var _oFirstTile;
   var _oSecondTile;
   var _oTimer;
   var _sLayout;
   static var _cInstance = null;
   function DataManager()
   {
      this._bXmlLoaded = false;
      this._aLevelContainer = new Array();
   }
   static function getInstance()
   {
      if(!_cInstance)
      {
         _cInstance = new mummy_3d_match.game.DataManager();
      }
      return _cInstance;
   }
   function xmlLoaded()
   {
      this._bXmlLoaded = true;
      var _loc4_ = new Array();
      var _loc3_;
      this._nFinalLevel = this._aLevelContainer.length;
      var _loc2_ = 0;
      while(_loc2_ < this._nFinalLevel)
      {
         _loc3_ = this._aLevelContainer[_loc2_]._sLayout;
         _loc4_[_loc2_] = Math.floor(_loc3_.length / 3 / 2);
         _loc2_ = _loc2_ + 1;
      }
      var _loc5_ = mummy_3d_match.game.Main.getInstance()._cGUIManager.getPanelInstance("PRELOADER_PANEL");
      _loc5_.preloadImages(_loc4_);
   }
   function setMcBoard(mcBoard)
   {
      this._mcBoard = mcBoard;
   }
   function initVars()
   {
      this._bGameOn = false;
      this._bPauseGame = false;
      this._nLevel = 0;
      this._nGameScore = 0;
      this._oTimer = this._mcBoard._parent._scTimer;
   }
   function loadNewLevel()
   {
      this._bGameOn = false;
      this._bPauseGame = false;
      this._oTimer.stopTimer();
      this._mcBoard.buildBoard();
      this._mcBoard._parent._smcForground.gotoAndStop(this._nLevel + 1);
      this._mcBoard._parent._smcBackground.gotoAndStop(this._nLevel + 1);
      mummy_3d_match.game.Main.getInstance()._cSoundManager.levelCompleteStart();
      this.loadLevelArrays();
      this.startRound();
   }
   function loadLevelArrays()
   {
      var _loc16_ = 0;
      var _loc15_ = 0;
      var _loc14_ = 0;
      var _loc2_ = new Array();
      var _loc9_ = new Array();
      var _loc18_ = this._aLevelContainer[this._nLevel];
      this._nMaxTimer = _loc18_._nTime;
      this._nPointVal = _loc18_._nPointVal;
      this._nXOffset = _loc18_._nXOffset;
      this._nYOffset = _loc18_._nYOffset;
      this._sLayout = _loc18_._sLayout;
      var _loc17_ = Math.floor(this._sLayout.length / 3);
      var _loc4_ = 0;
      var _loc11_;
      var _loc8_;
      var _loc7_;
      var _loc5_;
      while(_loc4_ < _loc17_)
      {
         _loc11_ = this._sLayout.substr(_loc4_ * 3,3);
         _loc8_ = _loc11_.charCodeAt(0) - 65;
         _loc7_ = _loc11_.charCodeAt(1) - 65;
         _loc5_ = _loc11_.charCodeAt(2) - 65;
         if(_loc8_ > _loc16_)
         {
            _loc16_ = _loc8_;
         }
         if(_loc7_ > _loc15_)
         {
            _loc15_ = _loc7_;
         }
         if(_loc5_ > _loc14_)
         {
            _loc14_ = _loc5_;
         }
         if(_loc2_[_loc5_] == undefined)
         {
            _loc2_[_loc5_] = new Array(0);
            _loc2_[_loc5_].push(0);
         }
         else
         {
            _loc2_[_loc5_].push(0);
         }
         _loc4_ = _loc4_ + 1;
      }
      this.setBoard(_loc16_,_loc15_,_loc14_);
      var _loc10_ = 0;
      var _loc12_ = 0;
      _loc4_ = 1;
      var _loc3_;
      while(_loc4_ < _loc2_.length)
      {
         _loc3_ = 0;
         while(_loc3_ < _loc2_[_loc4_].length)
         {
            if(_loc3_ + 1 < _loc2_[_loc4_].length)
            {
               _loc9_.push(_loc12_);
               _loc12_ = _loc12_ + 1;
            }
            _loc3_ += 2;
         }
         _loc4_ = _loc4_ + 1;
      }
      this._nTotalMatchables = _loc12_;
      trace(_loc9_);
      _loc9_ = this.shuffleDeck(_loc9_);
      _loc4_ = 1;
      while(_loc4_ < _loc2_.length)
      {
         _loc3_ = 0;
         while(_loc3_ < _loc2_[_loc4_].length)
         {
            if(_loc3_ + 1 < _loc2_[_loc4_].length)
            {
               _loc2_[_loc4_][_loc3_] = _loc9_[_loc10_];
               _loc2_[_loc4_][_loc3_ + 1] = _loc9_[_loc10_];
               _loc10_ = _loc10_ + 1;
            }
            else
            {
               _loc2_[_loc4_][_loc3_] = 1000;
            }
            _loc3_ += 2;
         }
         _loc2_[_loc4_] = this.shuffleDeck(_loc2_[_loc4_]);
         _loc4_ = _loc4_ + 1;
      }
      _loc4_ = 0;
      var _loc6_;
      var _loc13_;
      while(_loc4_ < _loc17_)
      {
         _loc11_ = this._sLayout.substr(_loc4_ * 3,3);
         _loc8_ = _loc11_.charCodeAt(0) - 65;
         _loc7_ = _loc11_.charCodeAt(1) - 65;
         _loc5_ = _loc11_.charCodeAt(2) - 65;
         _loc6_ = new mummy_3d_match.game.PieceData(_loc8_,_loc7_,_loc5_,this.getPieceId(_loc8_,_loc7_,_loc5_));
         _loc6_._aSet[0].x = _loc8_;
         _loc6_._aSet[0].y = _loc7_;
         _loc6_._nLayer = _loc5_;
         _loc6_._sLayer = String(_loc5_);
         this._aPieceMatrix[_loc8_][_loc7_].push(_loc6_);
         this._aPieceLayers[_loc5_].push(_loc6_);
         _loc13_ = this._mcBoard.createPiece(_loc8_,_loc7_,_loc5_,this.getPieceId(_loc8_,_loc7_,_loc5_),this.getLayerTube(_loc8_,_loc7_,_loc5_),_loc6_);
         _loc6_.setPiece(_loc13_[0],_loc13_[1]);
         _loc4_ = _loc4_ + 1;
      }
      _loc4_ = 0;
      while(_loc4_ < this._aPieceLayers.length)
      {
         _loc3_ = 0;
         while(_loc3_ < this._aPieceLayers[_loc4_].length)
         {
            if(_loc2_[_loc4_][_loc3_] == 1000)
            {
               this._aPieceLayers[_loc4_][_loc3_].setVal(_loc2_[_loc4_][_loc3_],"Round0_1000.png");
            }
            else
            {
               this._aPieceLayers[_loc4_][_loc3_].setVal(_loc2_[_loc4_][_loc3_],"Round0_" + _loc2_[_loc4_][_loc3_] + ".png");
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   function setBoard(nMaxCols, nMaxRows, nMaxLayers)
   {
      this._nMaxRows = nMaxRows + 1;
      this._nMaxCols = nMaxCols + 1;
      this._nMaxLayers = nMaxLayers + 1;
      var _loc9_ = this._aPieceMatrix.length;
      var _loc4_ = 0;
      var _loc8_;
      var _loc3_;
      var _loc6_;
      var _loc2_;
      while(_loc4_ < _loc9_)
      {
         _loc8_ = this._aPieceMatrix[_loc4_].length;
         _loc3_ = 0;
         while(_loc3_ < _loc8_)
         {
            _loc6_ = this._aPieceMatrix[_loc4_][_loc3_].length;
            _loc2_ = 0;
            while(_loc2_ < _loc6_)
            {
               _loc2_ = 0;
               while(_loc2_ < this._aPieceMatrix[_loc4_][_loc3_].length)
               {
                  this._aPieceMatrix[_loc4_][_loc3_][_loc2_].killMe();
                  _loc2_ = _loc2_ + 1;
               }
               delete this._aPieceMatrix[_loc4_][_loc3_][_loc2_];
               _loc2_ = _loc2_ + 1;
            }
            delete this._aPieceMatrix[_loc4_][_loc3_];
            _loc3_ = _loc3_ + 1;
         }
         delete this._aPieceMatrix[_loc4_];
         _loc4_ = _loc4_ + 1;
      }
      this._aPieceMatrix = new Array();
      var _loc7_ = 0;
      var _loc5_;
      while(_loc7_ < this._nMaxCols)
      {
         this._aPieceMatrix[_loc7_] = new Array(this._nMaxRows);
         _loc5_ = 0;
         while(_loc5_ < this._nMaxRows)
         {
            this._aPieceMatrix[_loc7_][_loc5_] = new Array();
            _loc5_ = _loc5_ + 1;
         }
         _loc7_ = _loc7_ + 1;
      }
      this._aPieceLayers = new Array(this._nMaxLayers);
      _loc7_ = 0;
      while(_loc7_ < this._nMaxLayers)
      {
         this._aPieceLayers[_loc7_] = new Array();
         _loc7_ = _loc7_ + 1;
      }
   }
   function getLayerTube(nCol, nRow, nLayer)
   {
      var _loc2_ = Math.floor((nLayer - 1) / 2);
      return (nRow + _loc2_) * this._nMaxLayers + nLayer;
   }
   function getPieceId(nCol, nRow, nLayer)
   {
      return nLayer * this._nMaxRows * this._nMaxCols + nRow * this._nMaxCols + nCol;
   }
   function startRound()
   {
      this._oFirstTile = undefined;
      this._oSecondTile = undefined;
      this._bAllowClick = true;
      this._nMovingPieces = 0;
      this._oTimer.setEndFunction(mx.utils.Delegate.create(this,this.timeRanOut));
      this._oTimer.startNewCountDown(this._nMaxTimer);
      this._bGameOn = true;
   }
   function getScore()
   {
      return this._nGameScore;
   }
   function setScore(nScore)
   {
      this._nGameScore = nScore;
   }
   function addScore(nScore)
   {
      this._nGameScore += nScore;
      this._mcBoard._parent.displayScore();
   }
   function checkPressedTile(cPData)
   {
      if(this._nMovingPieces > 1 && this._bLockMouseOnAnimate)
      {
         return false;
      }
      var _loc5_;
      var _loc3_;
      var _loc4_;
      var _loc2_;
      if(this._bAllowClick)
      {
         _loc5_ = cPData._nCol;
         _loc3_ = cPData._nRow;
         _loc4_ = cPData._nLayer;
         _loc2_ = 1 - cPData._nLayer % 2;
         if(this._aPieceMatrix[_loc5_ - _loc2_][_loc3_ - _loc2_][_loc4_]._bAlive == true)
         {
            return false;
         }
         if(this._aPieceMatrix[_loc5_ - _loc2_][_loc3_ - _loc2_ + 1][_loc4_]._bAlive == true)
         {
            return false;
         }
         if(this._aPieceMatrix[_loc5_ - _loc2_ + 1][_loc3_ - _loc2_ + 1][_loc4_]._bAlive == true)
         {
            return false;
         }
         if(this._aPieceMatrix[_loc5_ - _loc2_ + 1][_loc3_ - _loc2_][_loc4_]._bAlive == true)
         {
            return false;
         }
         return true;
      }
      return false;
   }
   function tileClosed(cTileData)
   {
      this._nMovingPieces = 0;
   }
   function tileOpening(cTileData)
   {
      this._nMovingPieces++;
   }
   function checkMatch(cTileData)
   {
      if(this._oFirstTile == undefined)
      {
         this._oFirstTile = cTileData;
      }
      else
      {
         this._oSecondTile = cTileData;
         if(this._oFirstTile == this._oSecondTile)
         {
            mummy_3d_match.game.Main.getInstance()._cSoundManager.incorrectChoiceStart();
            this._oFirstTile.closeTile();
            this._oFirstTile = undefined;
            this._oSecondTile = undefined;
         }
         else if(this._oFirstTile._nValue == this._oSecondTile._nValue && this._oFirstTile._nValue == 1000)
         {
            mummy_3d_match.game.Main.getInstance()._cSoundManager.findEyeStart();
            this._oFirstTile.closeTile();
            this._oSecondTile.closeTile();
            this._oFirstTile = undefined;
            this._oSecondTile = undefined;
         }
         else if(this._oFirstTile._nValue == 1000)
         {
            mummy_3d_match.game.Main.getInstance()._cSoundManager.findEyeStart();
            this._oFirstTile.theyMatch();
            this._oSecondTile.bonusLockOpen(true);
            this._oFirstTile = undefined;
            this._oSecondTile = undefined;
         }
         else if(this._oSecondTile._nValue == 1000)
         {
            mummy_3d_match.game.Main.getInstance()._cSoundManager.findEyeStart();
            this._oSecondTile.theyMatch();
            this._oFirstTile.bonusLockOpen(true);
            this._oFirstTile = undefined;
            this._oSecondTile = undefined;
         }
         else if(this._oFirstTile._nValue == this._oSecondTile._nValue)
         {
            mummy_3d_match.game.Main.getInstance()._cSoundManager.correctChoiceStart();
            this.removeMatchedTiles();
         }
         else
         {
            mummy_3d_match.game.Main.getInstance()._cSoundManager.incorrectChoiceStart();
            this._oFirstTile.closeTile();
            this._oSecondTile.closeTile();
            this._oFirstTile = undefined;
            this._oSecondTile = undefined;
         }
      }
   }
   function removeMatchedTiles()
   {
      var _loc3_;
      var _loc2_;
      var _loc4_;
      if(this._aPieceLayers[this._oFirstTile._nLayer + 1].length > 1)
      {
         _loc3_ = this._aPieceLayers[this._oFirstTile._nLayer + 1].length;
         do
         {
            var oChosenFirstTile = this._aPieceLayers[this._oFirstTile._nLayer + 1][random(_loc3_)];
         }
         while(oChosenFirstTile._nValue == 1000);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            if(oChosenFirstTile != this._aPieceLayers[this._oFirstTile._nLayer + 1][_loc2_] && oChosenFirstTile._nValue == this._aPieceLayers[this._oFirstTile._nLayer + 1][_loc2_]._nValue)
            {
               _loc4_ = this._nPointVal * this.Fibonacci(this._nMaxLayers + 1 - this._oFirstTile._nLayer);
               this.addScore(_loc4_);
               oChosenFirstTile.theyMatch();
               this._aPieceLayers[this._oFirstTile._nLayer + 1][_loc2_].theyMatch();
               this._nTotalMatchables--;
               break;
            }
            _loc2_ = _loc2_ + 1;
         }
      }
      _loc4_ = this._nPointVal * this.Fibonacci(this._nMaxLayers + 1 - this._oFirstTile._nLayer);
      this.addScore(_loc4_);
      this._oFirstTile.theyMatch();
      this._oSecondTile.theyMatch();
      this._oFirstTile = undefined;
      this._oSecondTile = undefined;
      this._nTotalMatchables--;
      if(this._nTotalMatchables < 1)
      {
         this._nLevel++;
         if(this._nLevel >= this._nFinalLevel)
         {
            this.gameOver();
         }
         else
         {
            this.endLevel();
         }
      }
   }
   function removeMe(oCurrTile)
   {
      this._nMovingPieces = 0;
      var _loc3_ = oCurrTile._nLayer;
      var _loc5_ = this._aPieceLayers[_loc3_].length;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         if(oCurrTile._nPieceID == this._aPieceLayers[_loc3_][_loc2_]._nPieceID)
         {
            this._aPieceLayers[_loc3_].splice(_loc2_,1);
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
      false;
   }
   function endLevel()
   {
      this._bAllowClick = false;
      this._mcBoard._parent._smcTimeBonus.playAnimation(2);
      var _loc2_ = Math.round(this._oTimer.getTime()) * 100;
      this.addScore(_loc2_);
      this._mcBoard._parent._smcTimeBonus._smcTB._sdtMyText.text = "+ " + _loc2_;
      this._oTimer.stopTimer();
      this.loadNewLevel();
   }
   function timeRanOut()
   {
      mummy_3d_match.game.Main.getInstance()._cSoundManager.timeOutStart();
      this.gameOver();
   }
   function resign()
   {
   }
   function pauseGame(bPauseGame)
   {
      if(bPauseGame == false)
      {
         trace("start " + bPauseGame);
         this._oTimer._smcSand.play();
         this._bPauseGame = false;
         this._oTimer.startTimer();
      }
      else
      {
         trace("start " + bPauseGame);
         this._oTimer._smcSand.stop();
         this._bPauseGame = true;
         trace(this._oTimer);
         this._oTimer.stopTimer();
      }
   }
   function gameOver()
   {
      this._bGameOn = false;
      this._bAllowClick = false;
      mummy_3d_match.game.Main.getInstance()._cEventManager.broadcastMessage("END_GAME");
   }
   function setLevelContainerFromXML()
   {
      var _loc1_ = new mummy_3d_match.game.LevelContainer();
      return _loc1_;
   }
   function shuffleDeck(arrCards)
   {
      var _loc5_;
      var _loc3_;
      var _loc2_ = arrCards.slice(0);
      var _loc4_ = _loc2_.length;
      var _loc1_ = 0;
      while(_loc1_ < _loc4_)
      {
         _loc5_ = _loc2_[_loc1_];
         _loc3_ = random(_loc4_);
         _loc2_[_loc1_] = _loc2_[_loc3_];
         _loc2_[_loc3_] = _loc5_;
         _loc1_ = _loc1_ + 1;
      }
      return _loc2_;
   }
   function Fibonacci(inNum)
   {
      var _loc2_;
      if(inNum <= 0)
      {
         _loc2_ = 0;
      }
      else if(inNum == 1)
      {
         _loc2_ = 1;
      }
      else
      {
         _loc2_ = this.Fibonacci(inNum - 2) + this.Fibonacci(inNum - 1);
      }
      return _loc2_;
   }
}
