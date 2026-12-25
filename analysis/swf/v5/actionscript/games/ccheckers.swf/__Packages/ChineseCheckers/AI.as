class ChineseCheckers.AI
{
   var _aChecked;
   var _aPossibleOpponentMoves;
   var _aPossiblePieceMoves;
   var _mcBoard;
   var _nBestMove;
   var _nBestPiece;
   var _nCompPlayerNumber;
   var _nCurrentFitness;
   var _nHighestFitness;
   var _nLocationRelevance;
   var _nMoveFrame;
   var _nOpponentNumber;
   var _nRandomness;
   var _nRandomnessDec;
   function AI()
   {
      this._aPossiblePieceMoves = new Array(10);
      this._aPossibleOpponentMoves = new Array(10);
   }
   function init(nPlayerNumber, nOpponentNumber, mcBoard)
   {
      this._nCompPlayerNumber = nPlayerNumber;
      this._nOpponentNumber = nOpponentNumber;
      this._mcBoard = mcBoard;
      this._nRandomness = 60;
      this._nLocationRelevance = 0.005;
      this._nRandomnessDec = 2;
   }
   function calculateFitness(nPlayer)
   {
      var _loc4_ = 0;
      var _loc2_ = 0;
      while(_loc2_ < 10)
      {
         if(nPlayer == 1)
         {
            _loc4_ += Math.sqrt(this._mcBoard._aPlayerPieces[nPlayer][_loc2_].nY - Math.abs(16 - Math.abs((this._mcBoard._aPlayerPieces[nPlayer][_loc2_].nX - 4) * 2 + this._mcBoard._aPlayerPieces[nPlayer][_loc2_].nY)) / 3);
         }
         else
         {
            _loc4_ += Math.sqrt(16 - this._mcBoard._aPlayerPieces[nPlayer][_loc2_].nY - Math.abs(16 - Math.abs((this._mcBoard._aPlayerPieces[nPlayer][_loc2_].nX - 4) * 2 + this._mcBoard._aPlayerPieces[nPlayer][_loc2_].nY)) / 3);
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc4_;
   }
   function findAllMoves(nPlayer, nPiece)
   {
      var _loc3_ = new Array();
      var _loc5_ = this._mcBoard._aPlayerPieces[nPlayer][nPiece].nX;
      var _loc4_ = this._mcBoard._aPlayerPieces[nPlayer][nPiece].nY;
      delete this._aChecked;
      this._aChecked = new Array(17);
      var _loc2_ = 0;
      while(_loc2_ < 17)
      {
         this._aChecked[_loc2_] = new Array(17);
         _loc2_ = _loc2_ + 1;
      }
      this.checkAdjacent(_loc5_ + 1,_loc4_ - 1,_loc3_);
      this.checkAdjacent(_loc5_ + 1,_loc4_,_loc3_);
      this.checkAdjacent(_loc5_,_loc4_ - 1,_loc3_);
      this.checkAdjacent(_loc5_,_loc4_ + 1,_loc3_);
      this.checkAdjacent(_loc5_ - 1,_loc4_,_loc3_);
      this.checkAdjacent(_loc5_ - 1,_loc4_ + 1,_loc3_);
      this.checkJumps(_loc5_,_loc4_,_loc3_);
      return _loc3_;
   }
   function checkJumps(nX, nY, allMoves)
   {
      this._aChecked[nX][nY] = true;
      this.checkAdjacentJump(nX,nY,1,-1,allMoves);
      this.checkAdjacentJump(nX,nY,1,0,allMoves);
      this.checkAdjacentJump(nX,nY,0,-1,allMoves);
      this.checkAdjacentJump(nX,nY,0,1,allMoves);
      this.checkAdjacentJump(nX,nY,-1,0,allMoves);
      this.checkAdjacentJump(nX,nY,-1,1,allMoves);
   }
   function checkAdjacent(nX, nY, allMoves)
   {
      if(nX >= 0 && nX < 17 && nY >= 0 && nY < 17 && this._aChecked[nX][nY] == undefined)
      {
         if(this._mcBoard._aPiecesGrid[nX][nY] == null)
         {
            allMoves.push({nX:nX,nY:nY});
         }
      }
   }
   function checkAdjacentJump(nX, nY, nDx, nDy, allMoves)
   {
      var _loc2_ = nX + nDx;
      var _loc3_ = nY + nDy;
      nX = _loc2_ + nDx;
      nY = _loc3_ + nDy;
      if(nX >= 0 && nX < 17 && nY >= 0 && nY < 17 && this._aChecked[nX][nY] == undefined)
      {
         if(this._mcBoard._aPiecesGrid[nX][nY] == null && this._mcBoard._aPiecesGrid[_loc2_][_loc3_] != null)
         {
            allMoves.push({nX:nX,nY:nY});
            this.checkJumps(nX,nY,allMoves);
         }
      }
   }
   function playMove()
   {
      this._nMoveFrame = -1;
      this._nBestPiece = -1;
      this._nHighestFitness = -9999;
      this._nCurrentFitness = this.calculateFitness(this._nCompPlayerNumber);
      trace("_nCurrentFitness " + this._nCurrentFitness);
      this._nRandomness -= this._nRandomnessDec;
      if(this._nRandomness < 0)
      {
         this._nRandomness = 0;
      }
   }
   function playBestMove()
   {
      trace("computer sending move");
      this._mcBoard.sendMovement(this._nCompPlayerNumber,this._nBestPiece,16 - this._aPossiblePieceMoves[this._nBestPiece][this._nBestMove].nX,16 - this._aPossiblePieceMoves[this._nBestPiece][this._nBestMove].nY);
   }
   function playMoveFrame(cp)
   {
      var _loc9_ = this._mcBoard._aPlayerPieces[this._nCompPlayerNumber][cp];
      var _loc21_ = 1 + (16 - _loc9_.nY) * this._nLocationRelevance;
      _loc21_ += random(this._nRandomness * 10) / 1000;
      this._aPossiblePieceMoves[cp] = this.findAllMoves(this._nCompPlayerNumber,cp);
      var _loc6_ = 0;
      var _loc23_;
      var _loc22_;
      var _loc24_;
      var _loc20_;
      var _loc19_;
      var _loc13_;
      var _loc14_;
      var _loc2_;
      var _loc16_;
      var _loc15_;
      var _loc3_;
      var _loc5_;
      var _loc12_;
      var _loc11_;
      var _loc4_;
      var _loc10_;
      var _loc8_;
      var _loc18_;
      var _loc17_;
      while(_loc6_ < this._aPossiblePieceMoves[cp].length)
      {
         _loc23_ = _loc9_.nX;
         _loc22_ = _loc9_.nY;
         this._mcBoard._aPiecesGrid[_loc9_.nX][_loc9_.nY] = null;
         this._mcBoard._aPiecesGrid[this._aPossiblePieceMoves[cp][_loc6_].nX][this._aPossiblePieceMoves[cp][_loc6_].nY] = _loc9_;
         _loc9_.nX = this._aPossiblePieceMoves[cp][_loc6_].nX;
         _loc9_.nY = this._aPossiblePieceMoves[cp][_loc6_].nY;
         _loc24_ = this.calculateFitness(this._nCompPlayerNumber);
         _loc20_ = _loc24_ / this._nCurrentFitness;
         if(this._mcBoard.checkForWin(this._nCompPlayerNumber))
         {
            _loc9_.nX = _loc23_;
            _loc9_.nY = _loc22_;
            this._mcBoard._aPiecesGrid[_loc9_.nX][_loc9_.nY] = _loc9_;
            this._mcBoard._aPiecesGrid[this._aPossiblePieceMoves[cp][_loc6_].nX][this._aPossiblePieceMoves[cp][_loc6_].nY] = null;
            this._mcBoard.sendMovement(this._nCompPlayerNumber,cp,16 - this._aPossiblePieceMoves[cp][_loc6_].nX,16 - this._aPossiblePieceMoves[cp][_loc6_].nY);
            delete this._mcBoard.onEnterFrame;
            return true;
         }
         _loc19_ = -9999;
         _loc3_ = 0;
         while(_loc3_ < 10)
         {
            _loc2_ = this._mcBoard._aPlayerPieces[this._nOpponentNumber][_loc3_];
            this._aPossibleOpponentMoves[_loc3_] = this.findAllMoves(this._nOpponentNumber,_loc3_);
            _loc5_ = 0;
            while(_loc5_ < this._aPossibleOpponentMoves[_loc3_].length)
            {
               _loc16_ = _loc2_.nX;
               _loc15_ = _loc2_.nY;
               _loc2_.nX = this._aPossibleOpponentMoves[_loc3_][_loc5_].nX;
               _loc2_.nY = this._aPossibleOpponentMoves[_loc3_][_loc5_].nY;
               _loc12_ = this.calculateFitness(this._nOpponentNumber);
               if(_loc19_ < _loc12_)
               {
                  _loc19_ = _loc12_;
                  _loc13_ = _loc3_;
                  _loc14_ = _loc5_;
               }
               _loc2_.nX = _loc16_;
               _loc2_.nY = _loc15_;
               _loc5_ = _loc5_ + 1;
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc2_ = this._mcBoard._aPlayerPieces[this._nOpponentNumber][_loc13_];
         _loc16_ = _loc2_.nX;
         _loc15_ = _loc2_.nY;
         this._mcBoard._aPiecesGrid[_loc2_.nX][_loc2_.nY] = null;
         this._mcBoard._aPiecesGrid[this._aPossibleOpponentMoves[_loc13_][_loc14_].nX][this._aPossibleOpponentMoves[_loc13_][_loc14_].nY] = _loc2_;
         _loc2_.nX = this._aPossibleOpponentMoves[_loc13_][_loc14_].nX;
         _loc2_.nY = this._aPossibleOpponentMoves[_loc13_][_loc14_].nY;
         _loc11_ = 0;
         while(_loc11_ < 10)
         {
            _loc4_ = this._mcBoard._aPlayerPieces[this._nCompPlayerNumber][_loc11_];
            _loc10_ = this.findAllMoves(this._nCompPlayerNumber,_loc11_);
            _loc8_ = 0;
            while(_loc8_ < _loc10_.length)
            {
               _loc18_ = _loc4_.nX;
               _loc17_ = _loc4_.nY;
               _loc4_.nX = _loc10_[_loc8_].nX;
               _loc4_.nY = _loc10_[_loc8_].nY;
               _loc12_ = this.calculateFitness(this._nCompPlayerNumber);
               if(this._mcBoard.checkForWin(this._nCompPlayerNumber))
               {
                  this._nBestPiece = cp;
                  this._nBestMove = _loc6_;
                  this._nHighestFitness = 9999;
               }
               else if(this._nHighestFitness < _loc21_ * _loc20_ * _loc12_)
               {
                  this._nBestPiece = cp;
                  this._nBestMove = _loc6_;
                  this._nHighestFitness = _loc21_ * _loc12_ * _loc20_;
               }
               _loc4_.nX = _loc18_;
               _loc4_.nY = _loc17_;
               _loc8_ = _loc8_ + 1;
            }
            _loc11_ = _loc11_ + 1;
         }
         _loc2_.nX = _loc16_;
         _loc2_.nY = _loc15_;
         this._mcBoard._aPiecesGrid[_loc2_.nX][_loc2_.nY] = _loc2_;
         this._mcBoard._aPiecesGrid[this._aPossibleOpponentMoves[_loc13_][_loc14_].nX][this._aPossibleOpponentMoves[_loc13_][_loc14_].nY] = null;
         _loc9_.nX = _loc23_;
         _loc9_.nY = _loc22_;
         this._mcBoard._aPiecesGrid[_loc9_.nX][_loc9_.nY] = _loc9_;
         this._mcBoard._aPiecesGrid[this._aPossiblePieceMoves[cp][_loc6_].nX][this._aPossiblePieceMoves[cp][_loc6_].nY] = null;
         _loc6_ = _loc6_ + 1;
      }
      return false;
   }
}
