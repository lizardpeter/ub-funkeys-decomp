class mummy_3d_match.game.Piece extends mummy_3d_match.common.ArkMc
{
   var _bActive;
   var _cMyData;
   var _mcTileShadow;
   var _nCol;
   var _nLayer;
   var _nMyNum;
   var _nPieceID;
   var _nRow;
   var _sImageUrl;
   var _sMyStatus;
   var _smcBrickMovie;
   var _smcClickArea;
   var _smcMaskMovie;
   var _smcMyImage;
   var _smcWildGlowMovie;
   var cacheAsBitmap;
   function Piece()
   {
      super();
      this.cacheAsBitmap = true;
   }
   function initValues(nId, nLayer, nTilesMade, cMyData, mcTileShadow)
   {
      this._nPieceID = nId;
      this._nLayer = nLayer;
      this._nMyNum = nTilesMade;
      this._cMyData = cMyData;
      this._mcTileShadow = mcTileShadow;
      this._sImageUrl = sImageUrl;
      this._bActive = false;
      this._sMyStatus = "closed";
      super.onInitialize();
      this.setTriggerEventByName("OpenFrame",mx.utils.Delegate.create(this,this.onOpenFrame));
      this.setTriggerEventByName("nowClosedFrame",mx.utils.Delegate.create(this,this.onClosed));
      this.setEndFunction(mx.utils.Delegate.create(this,this.onKillMe));
      this._smcClickArea.onPress = mx.utils.Delegate.create(this,this.pressPiece);
   }
   function pressPiece()
   {
      mummy_3d_match.game.Main.getInstance()._cSoundManager.chooseStoneStart();
      if(this._cMyData.checkClickStatus())
      {
         if(this._sMyStatus == "closed")
         {
            this._sMyStatus = "moving";
            this._bActive = true;
            this.playAnimation("RevealFrame");
            this._smcMaskMovie.gotoAndPlay("RevealFrame");
            this._smcBrickMovie.gotoAndPlay("RevealFrame");
            if(this._cMyData._nValue == 1000)
            {
               this._smcWildGlowMovie.gotoAndPlay("RevealFrame");
            }
            this._cMyData.tileOpening();
         }
         else if(this._sMyStatus == "lockedOpen")
         {
            this._cMyData.checkMatchStatus();
         }
         else if(this._sMyStatus == "open")
         {
            this._cMyData.checkMatchStatus();
            this._cMyData.tileOpening();
         }
      }
   }
   function onOpenFrame()
   {
      this._sMyStatus = "open";
      this.stopAnimation("OpenFrame");
      this._smcMaskMovie.gotoAndStop("OpenFrame");
      this._smcBrickMovie.gotoAndStop("OpenFrame");
      if(this._cMyData._nValue == 1000)
      {
         this._smcWildGlowMovie.gotoAndStop("OpenFrame");
      }
      this._cMyData.checkMatchStatus();
   }
   function onClosed()
   {
      this._sMyStatus = "closed";
      this._cMyData.tileClosed();
      this.stopAnimation(1);
      this._smcMaskMovie.gotoAndStop(1);
      this._smcBrickMovie.gotoAndStop(1);
      if(this._cMyData._nValue == 1000)
      {
         this._smcWildGlowMovie.gotoAndStop(1);
      }
   }
   function onKillMe()
   {
      this._sMyStatus = "killed";
      this.stopAnimation(1);
      this._smcMaskMovie.gotoAndStop(1);
      this._smcBrickMovie.gotoAndStop(1);
      this._mcTileShadow.removeMovieClip();
      if(this._cMyData._nValue == 1000)
      {
         this._smcWildGlowMovie.gotoAndStop(1);
      }
      this.killMe();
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
   function bonusLockOpen(bLockedOpen)
   {
      if(bLockedOpen)
      {
         this._sMyStatus = "lockedOpen";
         this.stopAnimation("OpenFrame");
         this._smcMaskMovie.gotoAndStop("OpenFrame");
         this._smcBrickMovie.gotoAndStop("OpenFrame");
         if(this._cMyData._nValue == 1000)
         {
            this._smcWildGlowMovie.gotoAndStop("OpenFrame");
         }
      }
      else if(this._sMyStatus == "lockedOpen")
      {
         this.closeTile();
      }
   }
   function closeTile()
   {
      if(this._sMyStatus != "lockedOpen")
      {
         this._sMyStatus = "moving";
         this.playAnimation("CloseMeFrame");
         this._smcMaskMovie.gotoAndPlay("CloseMeFrame");
         this._smcBrickMovie.gotoAndPlay("CloseMeFrame");
         if(this._cMyData._nValue == 1000)
         {
            this._smcWildGlowMovie.gotoAndPlay("CloseMeFrame");
         }
      }
   }
   function theyMatch()
   {
      this._sMyStatus = "moving";
      this.playAnimation("DestroyMeFrame");
      this._smcMaskMovie.gotoAndPlay("DestroyMeFrame");
      this._smcBrickMovie.gotoAndPlay("DestroyMeFrame");
      this._mcTileShadow.playAnimation(2);
   }
   function killMe()
   {
      this._cMyData.killMe();
   }
   function onReset()
   {
      trace("RESET");
   }
   function loadImage(sImageUrl)
   {
      this._sImageUrl = sImageUrl;
      var _loc2_ = new MovieClipLoader();
      var _loc3_ = new Object();
      _loc2_.addListener(_loc3_);
      _loc3_.onLoadInit = function(target_mc)
      {
      };
      _loc2_.loadClip(mummy_3d_match.game.Main.getInstance()._smcMyStage.path_s + "ptep_images/" + this._sImageUrl,this._smcMyImage._smcLoaderImgMov);
   }
}
