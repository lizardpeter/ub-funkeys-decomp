class mummy_3d_match.game.PieceData
{
   var _bAlive;
   var _bLockedOpen;
   var _mcPiece;
   var _mcShadow;
   var _nCol;
   var _nLayer;
   var _nPieceID;
   var _nRow;
   var _nValue;
   var _oDataManager;
   var _sImageUrl;
   var _aSet = new Array({x:-1,y:-1});
   function PieceData(nCol, nRow, nLayer, nPieceID)
   {
      this._nCol = nCol;
      this._nRow = nRow;
      this._nLayer = nLayer;
      this._nPieceID = nPieceID;
      this._aSet = new Array({x:-1,y:-1});
      this._bAlive = true;
      this._bLockedOpen = false;
      this._oDataManager = mummy_3d_match.game.DataManager.getInstance();
   }
   function setPiece(mcPiece, mcShadow)
   {
      this._mcPiece = mcPiece;
      this._mcShadow = mcShadow;
   }
   function getPieceID()
   {
      return this._nPieceID;
   }
   function getCurrentColumn()
   {
      return this._nCol;
   }
   function getCurrentRow()
   {
      return this._nRow;
   }
   function setGridPosition(nRow, nCol)
   {
      this._nRow = nRow;
      this._nCol = nCol;
   }
   function onInitialize()
   {
   }
   function setVal(nValue, sImageUrl)
   {
      this._nValue = nValue;
      this._sImageUrl = sImageUrl;
      this._mcPiece.loadImage(this._sImageUrl);
   }
   function checkClickStatus()
   {
      return this._oDataManager.checkPressedTile(this);
   }
   function checkMatchStatus()
   {
      this._oDataManager.checkMatch(this);
   }
   function closeTile()
   {
      this._mcPiece.closeTile();
   }
   function tileOpening()
   {
      this._oDataManager.tileOpening(this);
   }
   function tileClosed()
   {
      this._oDataManager.tileClosed(this);
   }
   function bonusLockOpen(bLockedOpen)
   {
      this._mcPiece.bonusLockOpen(true);
      this._bLockedOpen = bLockedOpen;
   }
   function theyMatch()
   {
      this._mcPiece.theyMatch();
   }
   function killMe()
   {
      this._bAlive = false;
      this._mcPiece.removeMovieClip();
      this._mcShadow.removeMovieClip();
      this._oDataManager.removeMe(this);
   }
}
