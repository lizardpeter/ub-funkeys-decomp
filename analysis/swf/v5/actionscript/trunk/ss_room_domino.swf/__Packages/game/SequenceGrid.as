class game.SequenceGrid extends MovieClip
{
   var bFirstRun;
   var m_nDominoTiles;
   var m_nMaxCols;
   var m_nMaxRows;
   var m_nPieceSize;
   var m_nStartingTile;
   var m_nZoom;
   var m_pActiveTiles;
   var m_pPoints;
   var m_pTileList;
   var nPaths;
   var onEnterFrame;
   var stg_mcBackground;
   var stg_mcBackingColor;
   var stg_mcDropListener;
   var stg_mcGridScrim;
   var stg_mcLineContainer;
   var stg_mcStartPiece;
   var stg_mcTestBox;
   var stg_mcTestDot;
   var stg_mcTileContainer;
   var stg_mcTileHighlight;
   function SequenceGrid()
   {
      super();
      this.stg_mcDropListener.onPress = function()
      {
         this._parent.processUserClick();
      };
      this.stg_mcStartPiece._visible = false;
      this.m_nMaxRows = 18;
      this.m_nMaxCols = 18;
      this.m_nPieceSize = 50.4;
      this.m_pTileList = new Array(this.m_nMaxRows * this.m_nMaxCols);
      this.m_nStartingTile = null;
      this.m_pPoints = new Array();
      this.m_pActiveTiles = new Array();
      this.m_nDominoTiles = 0;
      this.stg_mcBackingColor.stop();
   }
   function changeBackground(nBackground)
   {
      this.stg_mcBackingColor.gotoAndStop(nBackground + 1);
      this.stg_mcBackground.changeBackground(nBackground + 1);
   }
   function moveHorizontal(bLeft)
   {
      var _loc2_ = 0;
      if(bLeft)
      {
         _loc2_ = 201.6;
         if(this._x == -450)
         {
            this._x = -248.4;
         }
         else if(this._x <= -701.9)
         {
            this._x = -450;
         }
      }
      else
      {
         _loc2_ = 251.9;
         if(this._x == -450)
         {
            this._x = -701.9;
         }
         else if(this._x == -248.4)
         {
            this._x = -450;
         }
      }
   }
   function moveVertical(bUp)
   {
      var _loc2_ = 225;
      if(bUp)
      {
         if(this._y == -450)
         {
            this._y = -248.4;
         }
         else if(this._y <= -701.9)
         {
            this._y = -450;
         }
      }
      else if(this._y == -450)
      {
         this._y = -701.9;
      }
      else if(this._y == -248.4)
      {
         this._y = -450;
      }
   }
   function addStartPosition(nIndex, nXPos, nYPos)
   {
      this.m_nStartingTile = nIndex;
      var _loc2_;
      var _loc4_;
      if(nXPos != null && nYPos != null)
      {
         this.stg_mcStartPiece._x = nXPos;
         this.stg_mcStartPiece._y = nYPos;
      }
      else
      {
         _loc2_ = Math.floor(nIndex / this.m_nMaxRows);
         _loc4_ = Math.floor(nIndex % this.m_nMaxCols);
         this.stg_mcStartPiece._x = _loc4_ * this.m_nPieceSize + this.m_nPieceSize / 2;
         this.stg_mcStartPiece._y = _loc2_ * this.m_nPieceSize + this.m_nPieceSize / 2;
      }
      this.activateStartPiece(true);
   }
   function onMouseMove()
   {
      if(this._xmouse >= 0 && this._xmouse < this.stg_mcDropListener._width)
      {
         if(this._ymouse >= 0 && this._ymouse < this.stg_mcDropListener._height)
         {
            this.stg_mcTileHighlight._x = this._xmouse - this._xmouse % this.m_nPieceSize;
            this.stg_mcTileHighlight._y = this._ymouse - this._ymouse % this.m_nPieceSize;
            updateAfterEvent();
         }
      }
   }
   function onInitialize()
   {
      this.stg_mcBackground.createBackground(this.m_nMaxRows,this.m_nMaxCols);
   }
   function drawGrid()
   {
      this.stg_mcLineContainer.lineStyle(1,6401252,100);
      var _loc2_ = 1;
      while(_loc2_ < this.m_nMaxCols)
      {
         this.stg_mcLineContainer.moveTo(_loc2_ * this.m_nPieceSize,0);
         this.stg_mcLineContainer.lineTo(_loc2_ * this.m_nPieceSize,this.m_nMaxCols * this.m_nPieceSize);
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = 1;
      while(_loc2_ < this.m_nMaxRows)
      {
         this.stg_mcLineContainer.moveTo(0,_loc2_ * this.m_nPieceSize);
         this.stg_mcLineContainer.lineTo(this.m_nMaxRows * this.m_nPieceSize,_loc2_ * this.m_nPieceSize);
         _loc2_ = _loc2_ + 1;
      }
   }
   function getTile(nRow, nCol)
   {
      return this.m_pTileList[this.m_nMaxCols * nRow + nCol];
   }
   function rotateTile(nIndex)
   {
      this.m_pTileList[nIndex].rotateSequence();
   }
   function deleteTile(nIndex)
   {
      this.m_pTileList[nIndex].removeMovieClip();
      delete this.m_pTileList[nIndex];
      if(nIndex == this.m_nStartingTile)
      {
         this.activateStartPiece(false);
      }
   }
   function activateStartPiece(bActivate)
   {
      if(!bActivate)
      {
         this.m_nStartingTile = null;
      }
      this.stg_mcStartPiece._visible = bActivate;
      this._parent._parent._parent.activateStartPiece(bActivate,true);
   }
   function addTile(nIndex, nXPos, nYPos)
   {
      var _loc2_ = this.stg_mcTileContainer.attachMovie("MC_SequenceTile","Tile" + nIndex,this.stg_mcTileContainer.getNextHighestDepth());
      _loc2_._x = nXPos;
      _loc2_._y = nYPos;
      game.SequenceTile(_loc2_).onInitialize(nIndex,game.SequenceManager.getInstance().getSequenceType());
      this.m_pTileList[nIndex] = _loc2_;
      if(this.m_nStartingTile == null)
      {
         this.addStartPosition(nIndex,nXPos,nYPos);
      }
   }
   function changeTile(nIndex)
   {
      this.m_pTileList[nIndex].changeSequence(game.SequenceManager.getInstance().getSequenceType());
   }
   function getIndex(nRow, nCol)
   {
      return this.m_nMaxCols * nRow + nCol;
   }
   function playTile(nIndex)
   {
      this.m_pTileList[nIndex].playSequence();
   }
   function processUserClick()
   {
      var _loc5_ = this._xmouse - this._xmouse % this.m_nPieceSize + this.m_nPieceSize / 2;
      var _loc4_ = this._ymouse - this._ymouse % this.m_nPieceSize + this.m_nPieceSize / 2;
      var _loc6_ = Math.floor(_loc4_ / this.m_nPieceSize);
      var _loc7_ = Math.floor(_loc5_ / this.m_nPieceSize);
      var _loc2_ = this.getIndex(_loc6_,_loc7_);
      var _loc3_;
      if(!this.m_pTileList[_loc2_])
      {
         trace("ADD PIECE");
         this.addTile(_loc2_,_loc5_,_loc4_);
         this.m_nDominoTiles += this.m_pTileList[_loc2_].getDominoCount();
         this._parent._parent._parent.updateDominoCount(this.m_nDominoTiles);
      }
      else
      {
         _loc3_ = game.SequenceManager.getInstance().getActionType();
         if(_loc3_ == 0)
         {
            trace("CHANGE PIECE");
            this.changeTile(_loc2_);
         }
         else if(_loc3_ == 1)
         {
            trace("ROTATE PIECE");
            this.rotateTile(_loc2_);
         }
         else if(_loc3_ == 2)
         {
            trace("DELETE PIECE");
            this.m_nDominoTiles -= this.m_pTileList[_loc2_].getDominoCount();
            this._parent._parent._parent.updateDominoCount(this.m_nDominoTiles);
            this.deleteTile(_loc2_);
         }
         else if(_loc3_ == 3)
         {
            trace("MAKE START PIECE");
            this.addStartPosition(_loc2_,_loc5_,_loc4_);
         }
      }
   }
   function checkNeighborTile(nExitEdge, nIndex)
   {
      if(!this.m_pTileList[nIndex].wasClipPlayed(false))
      {
         if(Math.abs(nExitEdge - this.m_pTileList[nIndex].getEntryPosition()) == 2)
         {
            this.addActiveTile(nIndex);
            this.playTile(nIndex);
            if(this.m_pTileList[nIndex].isASplitPiece())
            {
               this.nPaths++;
               trace("ADD PATHS: " + this.nPaths);
            }
            return undefined;
         }
      }
      if(this.m_pTileList[nIndex].isABridgePiece())
      {
         if(!this.m_pTileList[nIndex].wasClipPlayed(true))
         {
            if(Math.abs(nExitEdge - this.m_pTileList[nIndex].getBridgeEntry()) == 2)
            {
               this.addActiveTile(nIndex);
               this.m_pTileList[nIndex].playBridgeSequence();
               return undefined;
            }
         }
      }
      this.deductPaths();
   }
   function deductPaths()
   {
      this.nPaths--;
      trace("MINUS PATHS: " + this.nPaths);
      if(this.nPaths == 0)
      {
         trace("NO neighbors");
         _root.sound_1.stop();
         this.m_nZoom = 375;
         this.addPointToQueue(-450,-450);
      }
   }
   function addActiveTile(nIndex)
   {
      this.m_pActiveTiles.push(nIndex);
      var _loc2_ = this.m_pTileList[this.m_pActiveTiles[0]];
      var _loc6_ = _loc2_._y;
      var _loc4_ = _loc2_._y;
      var _loc7_ = _loc2_._x;
      var _loc5_ = _loc2_._x;
      var _loc3_ = 1;
      while(_loc3_ < this.m_pActiveTiles.length)
      {
         _loc2_ = this.m_pTileList[this.m_pActiveTiles[_loc3_]];
         if(_loc2_._y < _loc6_)
         {
            _loc6_ = _loc2_._y;
         }
         else if(_loc2_._y > _loc4_)
         {
            _loc4_ = _loc2_._y;
         }
         if(_loc2_._x < _loc7_)
         {
            _loc7_ = _loc2_._x;
         }
         else if(_loc2_._x > _loc5_)
         {
            _loc5_ = _loc2_._x;
         }
         _loc3_ = _loc3_ + 1;
      }
      if(_loc5_ > _loc7_)
      {
         this.stg_mcTestBox._width = _loc5_ - _loc7_;
         this.stg_mcTestBox._x = _loc5_ - this.stg_mcTestBox._width / 2;
      }
      else
      {
         this.stg_mcTestBox._width = this.m_nPieceSize;
         this.stg_mcTestBox._x = _loc5_;
      }
      if(_loc4_ > _loc6_)
      {
         this.stg_mcTestBox._height = _loc4_ - _loc6_;
         this.stg_mcTestBox._y = _loc4_ - this.stg_mcTestBox._height / 2;
      }
      else
      {
         this.stg_mcTestBox._height = this.m_nPieceSize;
         this.stg_mcTestBox._y = _loc4_;
      }
      if(this.stg_mcTestBox._width > this.stg_mcTestBox._height)
      {
         this.m_nZoom = 450 * (20 / (this.stg_mcTestBox._width / this.m_nPieceSize + 4));
      }
      else
      {
         this.m_nZoom = 450 * (20 / (this.stg_mcTestBox._height / this.m_nPieceSize + 4));
      }
      var _loc9_ = -450 + (450 - this.stg_mcTestBox._x);
      var _loc8_ = -450 + (450 - this.stg_mcTestBox._y);
      this.addPointToQueue(_loc9_,_loc8_);
   }
   function removeActiveTile(nIndex)
   {
      var _loc2_ = this.m_pActiveTiles.length - 1;
      while(_loc2_ >= 0)
      {
         if(nIndex == this.m_pActiveTiles[_loc2_])
         {
            this.m_pActiveTiles.splice(_loc2_,1);
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function updateZoom()
   {
      var _loc4_ = 0.1;
      var _loc3_ = this.m_nZoom - this._parent._width;
      this._parent._width = this._parent._height += _loc3_ * _loc4_;
      var _loc5_ = 0.06315789473684211 * (this._parent._width - 375) + 10;
      _root.sound_1.setVolume(_loc5_);
   }
   function updatePanPosition()
   {
      this.updateZoom();
      var _loc2_ = 0.1;
      var _loc4_ = this.m_pPoints[0].x - this._x - 40;
      var _loc3_ = this.m_pPoints[0].y - this._y - 40;
      this._x += _loc4_ * _loc2_;
      this._y += _loc3_ * _loc2_;
   }
   function calculatePanPoint(nIndex)
   {
      var _loc3_ = -450 + (450 - this.m_pTileList[nIndex]._x);
      var _loc2_ = -450 + (450 - this.m_pTileList[nIndex]._y);
      this.addPointToQueue(_loc3_,_loc2_);
   }
   function addPointToQueue(nXPos, nYPos)
   {
      delete this.m_pPoints[0];
      this.m_pPoints[0] = new flash.geom.Point(nXPos,nYPos);
      this.stg_mcTestDot._x = nXPos;
      this.stg_mcTestDot._y = nYPos;
   }
   function emptyPanQueue()
   {
      while(this.m_pPoints.length)
      {
         delete this.m_pPoints.shift();
      }
   }
   function startPan(nIndex)
   {
      this.m_nZoom = 450 * (20 / (this.m_nPieceSize / this.m_nPieceSize + 4));
      this.stg_mcTestBox._height = this.stg_mcTestBox._width = this.m_nPieceSize;
      this.calculatePanPoint(nIndex);
      this.onEnterFrame = this.updatePanPosition;
      _root.sound_1.start(0,9999);
      this.nPaths = !this.m_pTileList[nIndex].isASplitPiece() ? 1 : 2;
   }
   function endPan()
   {
      delete this.onEnterFrame;
      this.emptyPanQueue();
      _root.sound_1.stop();
   }
   function showTileArrows(bShow)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.m_pTileList.length)
      {
         this.m_pTileList[_loc2_].showArrows(bShow);
         _loc2_ = _loc2_ + 1;
      }
   }
   function showEditUI(bShow)
   {
      this.stg_mcStartPiece._visible = bShow;
      this.stg_mcTileHighlight._visible = bShow;
      this.stg_mcLineContainer._visible = bShow;
      this.stg_mcDropListener._visible = bShow;
   }
   function startSequence()
   {
      this.bFirstRun = true;
      this.playTile(this.m_nStartingTile);
      this.startPan(this.m_nStartingTile);
   }
   function clearSequence()
   {
      while(this.m_pTileList.length)
      {
         this.deleteTile(0);
         this.m_pTileList.shift();
      }
      this.m_nDominoTiles = 0;
      this._parent._parent._parent.updateDominoCount(this.m_nDominoTiles);
      this.activateStartPiece(false);
   }
   function determineConnectedPieces()
   {
   }
   function sequenceComplete(nSequenceIndex, pExitPositions)
   {
      this.removeActiveTile(nSequenceIndex);
      var _loc4_ = Math.floor(nSequenceIndex / this.m_nMaxRows);
      var _loc5_ = Math.floor(nSequenceIndex % this.m_nMaxCols);
      var _loc2_ = 0;
      while(_loc2_ < pExitPositions.length)
      {
         if(pExitPositions[_loc2_] == 0)
         {
            if(_loc4_ < this.m_nMaxRows - 1)
            {
               this.checkNeighborTile(pExitPositions[_loc2_],this.getIndex(_loc4_ + 1,_loc5_));
            }
            else
            {
               this.deductPaths();
            }
         }
         else if(pExitPositions[_loc2_] == 1)
         {
            if(_loc5_ > 0)
            {
               this.checkNeighborTile(pExitPositions[_loc2_],this.getIndex(_loc4_,_loc5_ - 1));
            }
            else
            {
               this.deductPaths();
            }
         }
         else if(pExitPositions[_loc2_] == 2)
         {
            if(_loc4_ > 0)
            {
               this.checkNeighborTile(pExitPositions[_loc2_],this.getIndex(_loc4_ - 1,_loc5_));
            }
            else
            {
               this.deductPaths();
            }
         }
         else if(pExitPositions[_loc2_] == 3)
         {
            if(_loc5_ < this.m_nMaxCols - 1)
            {
               this.checkNeighborTile(pExitPositions[_loc2_],this.getIndex(_loc4_,_loc5_ + 1));
            }
            else
            {
               this.deductPaths();
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function attachTile(nSequenceIndex, nSequenceType, nSequenceRotation)
   {
      var _loc6_ = Math.floor(nSequenceIndex / this.m_nMaxRows);
      var _loc9_ = Math.floor(nSequenceIndex % this.m_nMaxCols);
      var _loc8_ = _loc9_ * this.m_nPieceSize + this.m_nPieceSize / 2;
      var _loc7_ = _loc6_ * this.m_nPieceSize + this.m_nPieceSize / 2;
      var _loc3_ = game.SequenceTile(this.stg_mcTileContainer.attachMovie("MC_SequenceTile","Tile" + nSequenceIndex,this.stg_mcTileContainer.getNextHighestDepth()));
      _loc3_._x = _loc8_;
      _loc3_._y = _loc7_;
      _loc3_.onInitialize(nSequenceIndex,nSequenceType);
      trace(nSequenceRotation);
      var _loc2_ = 0;
      while(_loc2_ < nSequenceRotation)
      {
         _loc3_.rotateSequence();
         _loc2_ = _loc2_ + 1;
      }
      this.m_nDominoTiles += _loc3_.getDominoCount();
      this._parent._parent._parent.updateDominoCount(this.m_nDominoTiles);
      _loc3_.hideArrows();
      this.m_pTileList[nSequenceIndex] = _loc3_;
   }
   function loadSequenceData(sSequenceData)
   {
      this.clearSequence();
      var _loc5_ = new XML(sSequenceData);
      this.addStartPosition(Number(_loc5_.firstChild.attributes.h),null,null);
      var _loc4_ = _loc5_.firstChild.childNodes;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc4_.length)
      {
         _loc2_ = _loc4_[_loc3_];
         this.attachTile(_loc2_.attributes.i,_loc2_.attributes.t,_loc2_.attributes.r);
         _loc3_ = _loc3_ + 1;
      }
      this.endLoadSequence();
      false;
   }
   function saveSequenceData()
   {
      var _loc4_ = new XML();
      var _loc5_ = _loc4_.createElement("s");
      _loc5_.attributes.h = this.m_nStartingTile;
      _loc4_.appendChild(_loc5_);
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this.m_pTileList.length)
      {
         if(this.m_pTileList[_loc2_])
         {
            _loc3_ = _loc4_.createElement("t");
            this.m_pTileList[_loc2_].getTileData(_loc3_);
            _loc5_.appendChild(_loc3_);
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc4_.toString();
   }
   function showPlayMode(bShow)
   {
      this.showEditUI(!bShow);
      this.showTileArrows(!bShow);
      this.stg_mcGridScrim._visible = !bShow;
      this.resetSequence(!bShow);
   }
   function startLoadSequence()
   {
      this.showEditUI(false);
      this.stg_mcGridScrim._visible = false;
   }
   function endLoadSequence()
   {
      this.showEditUI(false);
      this.stg_mcGridScrim._visible = false;
      this._x = -450 + (450 - this.m_pTileList[this.m_nStartingTile]._x);
      this._y = -450 + (450 - this.m_pTileList[this.m_nStartingTile]._y);
   }
   function resetSequence(bEditMode)
   {
      this.endPan();
      var _loc2_ = 0;
      while(_loc2_ < this.m_pTileList.length)
      {
         this.m_pTileList[_loc2_].resetSequence();
         _loc2_ = _loc2_ + 1;
      }
      while(this.m_pActiveTiles.length)
      {
         delete this.m_pActiveTiles.shift();
      }
      if(bEditMode)
      {
         this._x = this._y = -450;
      }
      else
      {
         this._x = -450 + (450 - this.m_pTileList[this.m_nStartingTile]._x);
         this._y = -450 + (450 - this.m_pTileList[this.m_nStartingTile]._y);
      }
      this._parent._xscale = this._parent._yscale = 100;
   }
}
