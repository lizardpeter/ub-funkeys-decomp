class mummy_3d_match.game.Board extends mummy_3d_match.common.ArkMc
{
   var _aPieceList;
   var _aShadowLayers;
   var _cDataManager;
   var _n3DOffsetX;
   var _n3DOffsetY;
   var _nBoxHeight;
   var _nBoxWidth;
   var _nPesrspect;
   var _nTilesMade;
   var _nTweak;
   var attachMovie;
   var createEmptyMovieClip;
   function Board()
   {
      super();
      this._aPieceList = new Array();
      this._aShadowLayers = new Array();
   }
   function onInitialize()
   {
      this._cDataManager = mummy_3d_match.game.DataManager.getInstance();
      this._cDataManager.setMcBoard(this);
      this.setBoardVisuals(85,41,0,-30,12,15);
   }
   function setBoardVisuals(nBoxWidth, nBoxHeight, n3DOffsetX, n3DOffsetY, nPesrspect, nTweak)
   {
      this._nTilesMade = 0;
      this._nBoxWidth = nBoxWidth;
      this._nBoxHeight = nBoxHeight;
      this._n3DOffsetX = n3DOffsetX;
      this._n3DOffsetY = n3DOffsetY;
      this._nPesrspect = nPesrspect;
      this._nTweak = nTweak;
      this.clearPieces();
   }
   function buildBoard()
   {
      this.clearPieces();
   }
   function createNewTile()
   {
   }
   function createPiece(nCol, nRow, nLayer, nId, nYtube, cMyData)
   {
      var _loc5_ = this._nBoxWidth * nCol * Math.cos(this._nPesrspect * 3.141592653589793 / 180);
      var _loc4_ = this._nBoxWidth * nCol * Math.sin(this._nPesrspect * 3.141592653589793 / 180);
      _loc5_ += this._nBoxHeight * nRow * Math.cos((this._nPesrspect + 90 + this._nTweak) * 3.141592653589793 / 180);
      _loc4_ += this._nBoxHeight * nRow * Math.sin((this._nPesrspect + 90 + this._nTweak) * 3.141592653589793 / 180);
      var _loc11_ = this._nBoxWidth * Math.cos(this._nPesrspect * 3.141592653589793 / 180) + this._nBoxHeight * Math.cos((this._nPesrspect + 90 + this._nTweak) * 3.141592653589793 / 180);
      var _loc9_ = this._nBoxWidth * Math.sin(this._nPesrspect * 3.141592653589793 / 180) + this._nBoxHeight * Math.sin((this._nPesrspect + 90 + this._nTweak) * 3.141592653589793 / 180);
      _loc5_ -= (nLayer - 1) % 2 * (_loc11_ / 2);
      _loc4_ -= (nLayer - 1) % 2 * (_loc9_ / 2);
      _loc5_ += (nLayer - 1) * this._n3DOffsetX;
      _loc4_ += (nLayer - 1) * this._n3DOffsetY;
      _loc5_ += this._cDataManager._nXOffset;
      _loc4_ += this._cDataManager._nYOffset;
      trace(nYtube);
      var _loc3_ = this.attachMovie("Piece0_1","Piece" + this._nTilesMade,nId + nYtube * 10000);
      if(this._aShadowLayers[nYtube] == undefined)
      {
         this._aShadowLayers[nYtube] = this.createEmptyMovieClip("mcTileShadow" + nYtube,nYtube * 10000);
         this._aShadowLayers[nYtube].blendMode = 3;
         this._aShadowLayers[nYtube]._alpha = 98 - 3 * nLayer;
      }
      var _loc7_ = this._aShadowLayers[nYtube].attachMovie("TileShadow","TileShadow" + this._nTilesMade,nId);
      _loc3_._visible = true;
      _loc7_._x = _loc3_._x = _loc5_;
      _loc7_._y = _loc3_._y = _loc4_;
      _loc3_.initValues(this._nTilesMade,nLayer,nId,cMyData,_loc7_);
      this._nTilesMade = this._nTilesMade + 1;
      var _loc8_ = new Array();
      _loc8_[0] = _loc3_;
      _loc8_[1] = _loc3_;
      return _loc8_;
   }
   function setPiece(nRow, nCol, nLayer, nId, cPiece)
   {
      this._aPieceList[nId] = cPiece;
   }
   function getPiece(nRow, nCol, nId, nLayer)
   {
      return this._aPieceList[nId];
   }
   function clearPieces()
   {
      var _loc2_ = 0;
      _loc2_ = 0;
      while(_loc2_ < this._aPieceList.length)
      {
         trace("removing clips?" + this._aPieceList[_loc2_]);
         this._aPieceList[_loc2_].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      this._aPieceList = new Array();
      _loc2_ = 0;
      while(_loc2_ < this._aShadowLayers.length)
      {
         this._aShadowLayers[_loc2_].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      this._aShadowLayers = new Array();
   }
}
