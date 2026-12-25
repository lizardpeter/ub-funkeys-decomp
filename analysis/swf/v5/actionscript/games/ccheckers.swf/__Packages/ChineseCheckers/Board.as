class ChineseCheckers.Board extends MovieClip
{
   var _aChecked;
   var _aFunkeyFilter;
   var _aHighlights;
   var _aPath;
   var _aPiecesGrid;
   var _aPlayerLayout;
   var _aPlayerPieces;
   var _aStartingX;
   var _aStartingY;
   var _bGameEnded;
   var _bHurryShown;
   var _bPaused;
   var _bReceiveMovement;
   var _bReceiveNextTurn;
   var _bYourTurn;
   var _cComputerAI;
   var _cDM;
   var _mcOpponentHighlight;
   var _mcSelectedPiece;
   var _nActivePlayer;
   var _nMissedTurns;
   var _nMoveNumber;
   var _nNumPlayers;
   var _nOppMoveNumber;
   var _nPauseTime;
   var _nPlayerNumber;
   var _nSecondsForMove;
   var _nStartMoveTime;
   var _sGameResult;
   var _smcFunkeyHead0;
   var _smcFunkeyHead1;
   var _smcHighlights;
   var _smcMessageBox;
   var _smcPieces;
   var nX;
   var nY;
   var onEnterFrame;
   function Board()
   {
      super();
      this.stop();
      this._smcMessageBox.stop();
      this._aStartingX = new Array(4,4,5,4,5,6,4,5,6,7);
      this._aStartingY = new Array(16,15,15,14,14,14,13,13,13,13);
      this._aPlayerLayout = new Array(undefined,undefined,new Array(0,3),new Array(0,2,4),new Array(0,1,3,4),new Array(0,1,2,3,4),new Array(0,1,2,3,4,5));
      this._aPiecesGrid = new Array(17);
      var _loc4_ = 0;
      while(_loc4_ < 17)
      {
         this._aPiecesGrid[_loc4_] = new Array(17);
         _loc4_ = _loc4_ + 1;
      }
      _loc4_ = 0;
      var _loc3_;
      while(_loc4_ < 4)
      {
         _loc3_ = 0;
         while(_loc3_ < 9)
         {
            this._aPiecesGrid[_loc4_][_loc3_] = -1;
            this._aPiecesGrid[_loc3_][_loc4_] = -1;
            _loc3_ = _loc3_ + 1;
         }
         _loc3_ = 13;
         while(_loc3_ < 17)
         {
            this._aPiecesGrid[_loc4_][_loc3_] = -1;
            this._aPiecesGrid[_loc3_][_loc4_] = -1;
            _loc3_ = _loc3_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      _loc4_ = 8;
      while(_loc4_ < 17)
      {
         _loc3_ = 13;
         while(_loc3_ < 17)
         {
            this._aPiecesGrid[_loc4_][_loc3_] = -1;
            this._aPiecesGrid[_loc3_][_loc4_] = -1;
            _loc3_ = _loc3_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      this._aPiecesGrid[0][9] = -1;
      this._aPiecesGrid[1][9] = -1;
      this._aPiecesGrid[2][9] = -1;
      this._aPiecesGrid[0][10] = -1;
      this._aPiecesGrid[1][10] = -1;
      this._aPiecesGrid[0][11] = -1;
      this._aPiecesGrid[9][0] = -1;
      this._aPiecesGrid[9][1] = -1;
      this._aPiecesGrid[9][2] = -1;
      this._aPiecesGrid[10][0] = -1;
      this._aPiecesGrid[10][1] = -1;
      this._aPiecesGrid[11][0] = -1;
      this._aPiecesGrid[16][5] = -1;
      this._aPiecesGrid[16][6] = -1;
      this._aPiecesGrid[16][7] = -1;
      this._aPiecesGrid[15][6] = -1;
      this._aPiecesGrid[15][7] = -1;
      this._aPiecesGrid[14][7] = -1;
      this._aPiecesGrid[7][14] = -1;
      this._aPiecesGrid[7][15] = -1;
      this._aPiecesGrid[7][16] = -1;
      this._aPiecesGrid[6][15] = -1;
      this._aPiecesGrid[6][16] = -1;
      this._aPiecesGrid[5][16] = -1;
      this._smcFunkeyHead0._visible = false;
      this._smcFunkeyHead0.stop();
      this._smcFunkeyHead1._visible = false;
      this._smcFunkeyHead1.stop();
      this._parent.setFunkeyHeads("1","2");
   }
   function onInitialize()
   {
      this._cDM = ChineseCheckers.DataManager.getInstance();
      this._nSecondsForMove = 20;
      trace("onInitialize board");
      this._smcMessageBox.setTriggerEventByName("opponentturnEnd",mx.utils.Delegate.create(this,this.computerPlay));
      this._smcMessageBox.setTriggerEventByName("youloseEnd",mx.utils.Delegate.create(this,this.gameEnded));
      this._smcMessageBox.setEndFunction(mx.utils.Delegate.create(this,this.gameEnded));
      this._smcMessageBox.stopAnimation();
      var _loc2_ = new flash.filters.GlowFilter(16777215,0.5,15,15,2.5,3,false,false);
      var _loc3_ = new flash.filters.GlowFilter(16777215,0.75,11,11,1.2,3,true,false);
      this._aFunkeyFilter = new Array(_loc2_,_loc3_);
   }
   function setPlayerInfo(nPlayers, nPlayerNumber)
   {
      this._nNumPlayers = nPlayers;
      this._nPlayerNumber = nPlayerNumber;
      trace("Player" + this._nPlayerNumber + ", " + this._nNumPlayers + " players");
      this._parent._smcWhiteBorders._visible = true;
      var _loc3_ = new flash.filters.ColorMatrixFilter(new Array(1.20880059061186,0.406459387182364,-0.615259977794223,0,40,-0.148432434307911,0.976542412102135,0.171890022205776,0,40,0.456067565692089,-0.523040612817636,1.06697304712555,0,40,0,0,0,1,0));
      var _loc2_ = new flash.filters.ColorMatrixFilter(new Array(-0.656320799721939,1.92911998804448,-0.0227991883225409,0,59.125,0.497415452481537,0.512523806897688,0.240060740620775,0,59.125,0.699281459019344,1.61872387046484,-1.06800532948419,0,59.125,0,0,0,1,0));
      if(this._nPlayerNumber == 0)
      {
         this._parent._smcPlayerColor.filters = [_loc2_];
         this._parent._smcOpponentColor.filters = [_loc3_];
         this._parent.setPlayerNames(ChineseCheckers.Main.getInstance()._sUserName,ChineseCheckers.Main.getInstance()._sOpName);
         ChineseCheckers.Main.getInstance()._smcMyStage._parent.setChatBubbleCrds({x:95,y:560},{x:620,y:560});
      }
      else if(this._nPlayerNumber == 1)
      {
         this._parent._smcPlayerColor.filters = [_loc3_];
         this._parent._smcOpponentColor.filters = [_loc2_];
         this._parent.setPlayerNames(ChineseCheckers.Main.getInstance()._sOpName,ChineseCheckers.Main.getInstance()._sUserName);
         ChineseCheckers.Main.getInstance()._smcMyStage._parent.setChatBubbleCrds({x:620,y:560},{x:95,y:560});
      }
      ChineseCheckers.Main.getInstance()._smcMyStage._parent.setChatMenuCrds({x:785,y:210});
      this._parent._smcPlayerColor._visible = true;
      this._parent._smcOpponentColor._visible = true;
   }
   function checkForWin(nPlayer)
   {
      var _loc2_;
      if(nPlayer == 0)
      {
         _loc2_ = 0;
         while(_loc2_ < 10)
         {
            if(this._aPlayerPieces[0][_loc2_].nY > 3)
            {
               return false;
            }
            _loc2_ = _loc2_ + 1;
         }
      }
      else
      {
         _loc2_ = 0;
         while(_loc2_ < 10)
         {
            if(this._aPlayerPieces[1][_loc2_].nY < 13)
            {
               return false;
            }
            _loc2_ = _loc2_ + 1;
         }
      }
      return true;
   }
   function resetBoard(nPlayers, nPlayerNumber)
   {
      this._aPlayerPieces = new Array(this._nNumPlayers);
      var _loc6_ = 0;
      while(_loc6_ < this._aPlayerPieces.length)
      {
         this._aPlayerPieces[_loc6_] = new Array(10);
         _loc6_ = _loc6_ + 1;
      }
      _loc6_ = 0;
      var _loc5_;
      var _loc4_;
      var _loc2_;
      while(_loc6_ < this._nNumPlayers)
      {
         _loc5_ = 0;
         while(_loc5_ < 10)
         {
            _loc4_ = this.transformCoordinate(this._aStartingX[_loc5_],this._aStartingY[_loc5_],this._aPlayerLayout[this._nNumPlayers][_loc6_]);
            _loc2_ = this._smcPieces.attachMovie("piece","piece" + _loc6_ + "_" + _loc5_,_loc4_.nY * 100 + _loc4_.nX);
            this._aPlayerPieces[_loc6_][_loc5_] = _loc2_;
            this._aPiecesGrid[_loc4_.nX][_loc4_.nY] = _loc2_;
            _loc2_._x = _loc4_.nX * 46 + _loc4_.nY * 23;
            _loc2_._y = _loc4_.nY * 28;
            _loc2_.nX = _loc4_.nX;
            _loc2_.nY = _loc4_.nY;
            _loc2_._nPieceNumber = _loc5_;
            _loc2_.stopAnimation();
            _loc2_._mcGamePiece.gotoAndStop(_loc6_ + 1);
            _loc2_._mcGamePiece.mcGlow._visible = false;
            if(_loc6_ == this._nPlayerNumber)
            {
               _loc2_._mcGamePiece.btnChoose.onRelease = function()
               {
                  var _loc2_ = this._parent._parent._parent._parent;
                  if(_loc2_._bYourTurn && _loc2_._bReceiveNextTurn && !_loc2_._bGameEnded)
                  {
                     ChineseCheckers.Main.getInstance()._cSoundManager.clickSushiStart();
                     if(_loc2_._mcSelectedPiece == this._parent._parent)
                     {
                        _loc2_.removeMoveOptions();
                     }
                     else
                     {
                        _loc2_._mcSelectedPiece._mcGamePiece.mcGlow._visible = false;
                        this._parent.mcGlow._visible = true;
                        _loc2_._mcSelectedPiece = this._parent._parent;
                        trace("(" + this._parent._parent.nX + "," + this._parent._parent.nY + ")");
                        _loc2_.showMoves(this._parent._parent.nX,this._parent._parent.nY);
                     }
                  }
                  else
                  {
                     trace("can\'t play");
                     trace("mcBoard._bYourTurn " + _loc2_._bYourTurn);
                     trace("mcBoard._bReceiveNextTurn " + _loc2_._bReceiveNextTurn);
                     trace("mcBoard._bGameEnded " + _loc2_._bGameEnded);
                  }
               };
            }
            else
            {
               _loc2_._mcGamePiece.btnChoose._visible = false;
            }
            _loc5_ = _loc5_ + 1;
         }
         _loc6_ = _loc6_ + 1;
      }
      if(ChineseCheckers.Main.getInstance()._nGameMode == 0)
      {
         this.receiveTurnNotification(0);
      }
   }
   function completeJump(mcPiece)
   {
      this._aPiecesGrid[mcPiece.nX][mcPiece.nY] = mcPiece;
      this._mcOpponentHighlight.removeMovieClip();
      if(ChineseCheckers.Main.getInstance()._nGameMode == 0)
      {
         if(!this.checkForGameOver(0) && !this.checkForGameOver(1))
         {
            this.receiveTurnNotification((this._nActivePlayer + 1) % 2);
         }
      }
      else
      {
         ChineseCheckers.Main.getInstance()._cGamePlugin.sendXML(new XML("<rt bid=\"" + ChineseCheckers.Main.getInstance()._cGamePlugin.sBID + "\"/>"));
      }
   }
   function removeMoveOptions()
   {
      trace("removing move options!");
      this._mcSelectedPiece._mcGamePiece.mcGlow._visible = false;
      this._mcSelectedPiece = null;
      var _loc2_ = 0;
      while(_loc2_ < this._aHighlights.length)
      {
         this._aHighlights[_loc2_].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      delete this._aHighlights;
      this._aHighlights = new Array();
   }
   function gameEnded()
   {
      trace("gameEnded");
      this._smcMessageBox.stopAnimation();
      var _loc4_ = (this._nPlayerNumber + 1) % 2;
      var _loc6_ = 0;
      var _loc5_ = 0;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < 10)
      {
         _loc3_ = this.transformCoordinate(this._aPlayerPieces[this._nPlayerNumber][_loc2_].nX,this._aPlayerPieces[this._nPlayerNumber][_loc2_].nY,this._aPlayerLayout[this._nNumPlayers][this._nPlayerNumber]);
         if(_loc3_.nY <= 3)
         {
            _loc6_ = _loc6_ + 1;
         }
         _loc3_ = this.transformCoordinate(this._aPlayerPieces[_loc4_][_loc2_].nX,this._aPlayerPieces[_loc4_][_loc2_].nY,this._aPlayerLayout[this._nNumPlayers][_loc4_]);
         if(_loc3_.nY <= 3)
         {
            _loc5_ = _loc5_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      var _loc7_;
      var _loc8_;
      if(this._sGameResult == "0")
      {
         _loc7_ = 1000 + 100 * _loc6_ - 50 * _loc5_ - 5 * this._nMoveNumber;
         _loc8_ = 100 * _loc5_ - 2 * this._nOppMoveNumber;
      }
      else if(this._sGameResult == "1")
      {
         _loc7_ = 100 * _loc6_ - 2 * this._nMoveNumber;
         _loc8_ = 1000 + 100 * _loc5_ - 50 * _loc6_ - 5 * this._nOppMoveNumber;
      }
      else
      {
         _loc7_ = 100 * _loc6_ - 2 * this._nMoveNumber;
         _loc8_ = 100 * _loc5_ - 2 * this._nOppMoveNumber;
      }
      if(_loc7_ < 0)
      {
         _loc7_ = 0;
      }
      if(_loc8_ < 0)
      {
         _loc8_ = 0;
      }
      if(ChineseCheckers.Main.getInstance()._nGameMode == 0)
      {
         ChineseCheckers.Main.getInstance()._smcMyStage._parent.gameOver(_loc7_);
      }
      else
      {
         ChineseCheckers.Main.getInstance()._smcMyStage._parent.gameOver(_loc7_,_loc8_,this._sGameResult);
      }
   }
   function checkForGameOver(nPlayer)
   {
      if(this.checkForWin(nPlayer))
      {
         if(nPlayer == this._nPlayerNumber)
         {
            this._sGameResult = "0";
            this._smcMessageBox.playAnimation("youwin");
         }
         else
         {
            this._sGameResult = "1";
            this._smcMessageBox.playAnimation("youlose");
         }
         this._parent["_stxTime" + nPlayer].text = "";
         this._bGameEnded = true;
         this["_smcFunkeyHead" + this._nActivePlayer].filters = null;
      }
      return this._bGameEnded;
   }
   function timerCountdown()
   {
      if(this._bPaused)
      {
         return undefined;
      }
      var _loc2_ = this._nSecondsForMove - Math.floor((getTimer() - this._nStartMoveTime) * 0.001);
      if(_loc2_ < 0)
      {
         delete this.onEnterFrame;
         this.skippedTurn(this._nActivePlayer);
         if(ChineseCheckers.Main.getInstance()._nGameMode == 0)
         {
            if(this._nMissedTurns == 3)
            {
               this._parent["_smcPlayerTurns" + this._nActivePlayer].gotoAndStop("3Missed");
               this._sGameResult = "9";
               this._smcMessageBox.playAnimation("youlose");
            }
            else
            {
               this.receiveTurnNotification((this._nActivePlayer + 1) % 2);
            }
         }
         return undefined;
      }
      if(_loc2_ < 10)
      {
         if(_loc2_ <= 5 && !this._bHurryShown && this._bYourTurn)
         {
            this._bHurryShown = true;
         }
         _loc2_ = "0" + _loc2_;
      }
      if(ChineseCheckers.Main.getInstance()._nGameMode == 0 && this._nActivePlayer == 1 && this._cComputerAI._nMoveFrame >= -1)
      {
         if(this._cComputerAI._nMoveFrame % 2 == 0)
         {
            if(this._cComputerAI.playMoveFrame(Math.floor(this._cComputerAI._nMoveFrame / 2)))
            {
               return undefined;
            }
         }
         this._cComputerAI._nMoveFrame++;
         if(this._cComputerAI._nMoveFrame == 20)
         {
            this._cComputerAI.playBestMove();
         }
      }
      this._parent["_stxTime" + this._nActivePlayer].text = ":" + _loc2_;
   }
   function skippedTurn(nPlayer)
   {
      if(nPlayer == this._nPlayerNumber)
      {
         trace("turn missed!");
         this.removeMoveOptions();
         this._bYourTurn = false;
         this._nMissedTurns++;
         ChineseCheckers.Main.getInstance()._cSoundManager.timeUpStart();
      }
   }
   function startNextTurn()
   {
      this._nStartMoveTime = getTimer();
      var _loc2_ = (this._nNumPlayers + this._nActivePlayer - 1) % this._nNumPlayers;
      this._parent["_stxTime" + _loc2_].text = "";
      this.onEnterFrame = this.timerCountdown;
      if(this._bYourTurn)
      {
         this._smcMessageBox.gotoAndPlay("yourturn");
         ChineseCheckers.Main.getInstance()._cSoundManager.yourTurnStart();
      }
      else
      {
         this._smcMessageBox.playAnimation("opponentturn");
         if(ChineseCheckers.Main.getInstance()._nGameMode == 0)
         {
            this._cComputerAI._nMoveFrame = -2;
         }
      }
      this["_smcFunkeyHead" + _loc2_].filters = null;
      this["_smcFunkeyHead" + this._nActivePlayer].filters = this._aFunkeyFilter;
      this._bReceiveNextTurn = true;
   }
   function computerPlay()
   {
      this._smcMessageBox.stopAnimation();
      if(ChineseCheckers.Main.getInstance()._nGameMode == 0)
      {
         this._cComputerAI.playMove();
      }
   }
   function movePiece(nX, nY)
   {
      trace("Move to :" + nX + " " + nY);
      delete this._aChecked;
      this._aChecked = new Array(17);
      var _loc2_ = 0;
      while(_loc2_ < 17)
      {
         this._aChecked[_loc2_] = new Array(17);
         _loc2_ = _loc2_ + 1;
      }
      this._smcMessageBox.gotoAndStop(1);
      this._aPiecesGrid[this._mcSelectedPiece.nX][this._mcSelectedPiece.nY] = null;
      var _loc5_;
      if(Math.abs(this._mcSelectedPiece.nX - nX) <= 1 && Math.abs(this._mcSelectedPiece.nY - nY) <= 1 && Math.abs(this._mcSelectedPiece.nX - nX + this._mcSelectedPiece.nY - nY) <= 1)
      {
         trace("1 space away");
         _loc5_ = this._mcSelectedPiece.nY >= nY ? nY : this._mcSelectedPiece.nY;
         this._mcSelectedPiece.nX = nX;
         this._mcSelectedPiece.nY = nY;
         this._mcSelectedPiece.swapDepths(_loc5_ * 100 + 50);
         this._mcSelectedPiece.nFramesLeft = 5;
         this._mcSelectedPiece.slideToLocation();
         this._mcSelectedPiece = null;
      }
      else
      {
         trace("finding path");
         delete this._aPath;
         this._aPath = this.findPath(this._mcSelectedPiece.nX,this._mcSelectedPiece.nY,nX,nY,0);
         this._mcSelectedPiece.triggerNextAnimation();
      }
      _loc2_ = 0;
      while(_loc2_ < this._aHighlights.length)
      {
         this._aHighlights[_loc2_].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      delete this._aHighlights;
      this._aHighlights = new Array();
   }
   function findPath(nStartX, nStartY, nEndX, nEndY, nIteration)
   {
      var _loc5_ = null;
      var _loc2_;
      nIteration = nIteration + 1;
      if(this._aChecked[nStartX][nStartY] != undefined && this._aChecked[nStartX][nStartY] <= nIteration || this._aPiecesGrid[nStartX][nStartY] == -1)
      {
         return null;
      }
      this._aChecked[nStartX][nStartY] = nIteration;
      if(nStartX == nEndX && nStartY == nEndY)
      {
         return new Array();
      }
      if(this._aPiecesGrid[nStartX - 1][nStartY] != null && this._aPiecesGrid[nStartX - 2][nStartY] == null)
      {
         _loc2_ = this.findPath(nStartX - 2,nStartY,nEndX,nEndY,nIteration);
         if(_loc2_ != null)
         {
            _loc2_.push("jump_l");
            if(_loc5_.length > _loc2_.length || _loc5_ == null)
            {
               _loc5_ = _loc2_;
            }
         }
      }
      if(this._aPiecesGrid[nStartX - 1][nStartY + 1] != null && this._aPiecesGrid[nStartX - 2][nStartY + 2] == null)
      {
         _loc2_ = this.findPath(nStartX - 2,nStartY + 2,nEndX,nEndY,nIteration);
         if(_loc2_ != null)
         {
            _loc2_.push("jump_dl");
            if(_loc5_.length > _loc2_.length || _loc5_ == null)
            {
               _loc5_ = _loc2_;
            }
         }
      }
      if(this._aPiecesGrid[nStartX][nStartY - 1] != null && this._aPiecesGrid[nStartX][nStartY - 2] == null)
      {
         _loc2_ = this.findPath(nStartX,nStartY - 2,nEndX,nEndY,nIteration);
         if(_loc2_ != null)
         {
            _loc2_.push("jump_ul");
            if(_loc5_.length > _loc2_.length || _loc5_ == null)
            {
               _loc5_ = _loc2_;
            }
         }
      }
      if(this._aPiecesGrid[nStartX][nStartY + 1] != null && this._aPiecesGrid[nStartX][nStartY + 2] == null)
      {
         _loc2_ = this.findPath(nStartX,nStartY + 2,nEndX,nEndY,nIteration);
         if(_loc2_ != null)
         {
            _loc2_.push("jump_dr");
            if(_loc5_.length > _loc2_.length || _loc5_ == null)
            {
               _loc5_ = _loc2_;
            }
         }
      }
      if(this._aPiecesGrid[nStartX + 1][nStartY] != null && this._aPiecesGrid[nStartX + 2][nStartY] == null)
      {
         _loc2_ = this.findPath(nStartX + 2,nStartY,nEndX,nEndY,nIteration);
         if(_loc2_ != null)
         {
            _loc2_.push("jump_r");
            if(_loc5_.length > _loc2_.length || _loc5_ == null)
            {
               _loc5_ = _loc2_;
            }
         }
      }
      if(this._aPiecesGrid[nStartX + 1][nStartY - 1] != null && this._aPiecesGrid[nStartX + 2][nStartY - 2] == null)
      {
         _loc2_ = this.findPath(nStartX + 2,nStartY - 2,nEndX,nEndY,nIteration);
         if(_loc2_ != null)
         {
            _loc2_.push("jump_ur");
            if(_loc5_.length > _loc2_.length || _loc5_ == null)
            {
               _loc5_ = _loc2_;
            }
         }
      }
      return _loc5_;
   }
   function showMoves(nX, nY)
   {
      delete this._aChecked;
      this._aChecked = new Array(17);
      var _loc2_ = 0;
      while(_loc2_ < 17)
      {
         this._aChecked[_loc2_] = new Array(17);
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = 0;
      while(_loc2_ < this._aHighlights.length)
      {
         this._aHighlights[_loc2_].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      delete this._aHighlights;
      this._aHighlights = new Array();
      this.checkAdjacent(nX + 1,nY - 1);
      this.checkAdjacent(nX + 1,nY);
      this.checkAdjacent(nX,nY - 1);
      this.checkAdjacent(nX,nY + 1);
      this.checkAdjacent(nX - 1,nY);
      this.checkAdjacent(nX - 1,nY + 1);
      this.checkJumps(nX,nY);
   }
   function checkAdjacent(nX, nY, nDx, nDy)
   {
      if(nX >= 0 && nX < 17 && nY >= 0 && nY < 17 && this._aChecked[nX][nY] == undefined)
      {
         if(this._aPiecesGrid[nX][nY] == null)
         {
            this.addMoveOption(nX,nY);
         }
      }
   }
   function checkJumps(nX, nY)
   {
      this._aChecked[nX][nY] = true;
      this.checkAdjacentJump(nX,nY,1,-1);
      this.checkAdjacentJump(nX,nY,1,0);
      this.checkAdjacentJump(nX,nY,0,-1);
      this.checkAdjacentJump(nX,nY,0,1);
      this.checkAdjacentJump(nX,nY,-1,0);
      this.checkAdjacentJump(nX,nY,-1,1);
   }
   function checkAdjacentJump(nX, nY, nDx, nDy)
   {
      var _loc4_ = nX + nDx;
      var _loc5_ = nY + nDy;
      nX = _loc4_ + nDx;
      nY = _loc5_ + nDy;
      if(nX >= 0 && nX < 17 && nY >= 0 && nY < 17 && this._aChecked[nX][nY] == undefined)
      {
         if(this._aPiecesGrid[nX][nY] == null && this._aPiecesGrid[_loc4_][_loc5_] != null)
         {
            this.addMoveOption(nX,nY);
            this.checkJumps(nX,nY);
         }
      }
   }
   function addMoveOption(nX, nY)
   {
      var _loc2_ = this._smcHighlights.attachMovie("highlight" + this._nPlayerNumber,"highlight" + this._aHighlights.length,this._aHighlights.length);
      this._aHighlights.push(_loc2_);
      _loc2_._x = nX * 46 + nY * 23;
      _loc2_._y = nY * 28;
      _loc2_.stop();
      _loc2_.nX = nX;
      _loc2_.nY = nY;
      _loc2_.onRollOver = function()
      {
         this.gotoAndStop("select");
      };
      _loc2_.onRollOut = function()
      {
         this.gotoAndStop("normal");
      };
      _loc2_.onRelease = function()
      {
         var _loc2_ = this._parent._parent;
         if(_loc2_._bYourTurn)
         {
            _loc2_._bYourTurn = false;
            _loc2_._nMissedTurns = 0;
            _loc2_.sendMovement(_loc2_._nPlayerNumber,_loc2_._mcSelectedPiece._nPieceNumber,this.nX,this.nY);
         }
      };
   }
   function sendMovement(nPlayer, nPiece, nNewX, nNewY)
   {
      this._bReceiveNextTurn = false;
      if(ChineseCheckers.Main.getInstance()._nGameMode == 1)
      {
         ChineseCheckers.Main.getInstance()._cGamePlugin.sendXML(new XML("<mv bid=\"" + ChineseCheckers.Main.getInstance()._cGamePlugin.sBID + "\" pi=\"" + nPiece + "\" x=\"" + nNewX + "\" y=\"" + nNewY + "\"/>"));
      }
      else
      {
         this.receiveMovement(nPlayer,nPiece,nNewX,nNewY);
      }
   }
   function receiveMovement(nPlayer, nPiece, nNewX, nNewY)
   {
      delete this.onEnterFrame;
      trace("Receive :" + nNewX + " " + nNewY + " - Pl" + nPlayer + " Pc" + nPiece);
      this._mcSelectedPiece = this._aPlayerPieces[nPlayer][nPiece];
      this._mcSelectedPiece._mcGamePiece.mcGlow._visible = true;
      var _loc2_ = this.transformCoordinate(nNewX,nNewY,this._aPlayerLayout[this._nNumPlayers][nPlayer]);
      this._mcOpponentHighlight = this._smcHighlights.attachMovie("highlight" + nPlayer,"moveHighlight",1);
      this._mcOpponentHighlight._x = this._mcSelectedPiece.nX * 46 + this._mcSelectedPiece.nY * 23;
      this._mcOpponentHighlight._y = this._mcSelectedPiece.nY * 28;
      this._mcOpponentHighlight.stop();
      this.movePiece(_loc2_.nX,_loc2_.nY);
      this._bReceiveMovement = true;
   }
   function receiveTurnNotification(nPlayer)
   {
      delete this.onEnterFrame;
      if(this._mcSelectedPiece != null)
      {
         this.removeMoveOptions();
      }
      if(this._bReceiveMovement)
      {
         this._parent["_smcPlayerTurns" + this._nActivePlayer].gotoAndStop("0Missed");
      }
      else
      {
         this._parent["_smcPlayerTurns" + this._nActivePlayer].play();
      }
      this._bReceiveMovement = false;
      trace("nPlayer " + nPlayer);
      this._nActivePlayer = nPlayer;
      if(nPlayer == this._nPlayerNumber)
      {
         trace("your turn");
         trace("Move number: " + this._nMoveNumber);
         this._bYourTurn = true;
         this._nMoveNumber++;
      }
      else
      {
         this._bYourTurn = false;
         this._nOppMoveNumber++;
      }
      this.startNextTurn();
   }
   function transformCoordinate(nX, nY, nPos)
   {
      nPos = (6 + nPos - this._aPlayerLayout[this._nNumPlayers][this._nPlayerNumber]) % 6;
      nX -= 8;
      nY -= 8;
      switch(nPos)
      {
         case 0:
            return {nX:nX + 8,nY:nY + 8};
         case 1:
            return {nX:- nY + 8,nY:nX + nY + 8};
         case 2:
            return {nX:- nX - nY + 8,nY:nX + 8};
         case 3:
            return {nX:- nX + 8,nY:- nY + 8};
         case 4:
            return {nX:nY + 8,nY:- nX - nY + 8};
         case 5:
            return {nX:nX + nY + 8,nY:- nX + 8};
         default:
            return;
      }
   }
   function clearBoard()
   {
      var _loc4_ = 0;
      var _loc2_;
      var _loc3_;
      while(_loc4_ < this._nNumPlayers)
      {
         _loc2_ = 0;
         while(_loc2_ < 10)
         {
            _loc3_ = this._aPlayerPieces[_loc4_][_loc2_];
            this._aPiecesGrid[_loc3_.nX][_loc3_.nY] = null;
            _loc3_.removeMovieClip();
            _loc2_ = _loc2_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      this._parent.hideWaitingForOpponent();
   }
   function onReset()
   {
      this._cDM.setScore(0);
      this._parent.setScore(0);
      if(ChineseCheckers.Main.getInstance()._nGameMode == 0)
      {
         this._cComputerAI = new ChineseCheckers.AI();
         this._cComputerAI.init(1,0,this);
         this.setPlayerInfo(2,0);
      }
      this._bGameEnded = false;
      this._bYourTurn = false;
      this._bReceiveNextTurn = false;
      this._bPaused = false;
      this._nMoveNumber = 0;
      this._nOppMoveNumber = 0;
      this._nMissedTurns = 0;
      this._bReceiveMovement = false;
      this._parent._smcPlayerTurns0.gotoAndStop("0Missed");
      this._parent._smcPlayerTurns1.gotoAndStop("0Missed");
      this.resetBoard();
      ChineseCheckers.Main.getInstance()._smcMyStage._parent.gameStart(false);
   }
   function pauseGame(bPaused)
   {
      if(ChineseCheckers.Main.getInstance()._nGameMode == 0)
      {
         this._parent.swapScrim();
         if(bPaused)
         {
            this._nPauseTime = getTimer();
         }
         else
         {
            if(this._nStartMoveTime > this._nPauseTime)
            {
               this._nPauseTime = this._nStartMoveTime;
            }
            this._nStartMoveTime += getTimer() - this._nPauseTime;
         }
         this._bPaused = bPaused;
      }
   }
   function receiveGameOver(nWinner)
   {
      this._sGameResult = String(nWinner);
      this._bGameEnded = true;
      this._parent["_stxTime" + this._nActivePlayer].text = "";
      this["_smcFunkeyHead" + this._nActivePlayer].filters = null;
      if(nWinner == 7 || nWinner == 9)
      {
         this._parent["_smcPlayerTurns" + this._nActivePlayer].gotoAndStop("3Missed");
      }
      if(nWinner == 0)
      {
         this._smcMessageBox.playAnimation("youwin");
      }
      else if(nWinner == 1)
      {
         this._smcMessageBox.playAnimation("youlose");
      }
      else
      {
         delete this.onEnterFrame;
         this.gameEnded();
      }
   }
}
