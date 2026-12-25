class mummy_3d_match.game.PreloaderPanel extends mummy_3d_match.common.GUIPanel
{
   var _nImages;
   var _nLoadedImages;
   var _smcLoaderImgMov;
   function PreloaderPanel()
   {
      super.registerPanel(this,"PRELOADER_PANEL");
   }
   function onInitialize()
   {
      super.showMe(false);
      trace("registerpanel");
   }
   function preloadImages(aImageList)
   {
      this._nImages = 0;
      this._nLoadedImages = 0;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < aImageList.length)
      {
         _loc2_ = 0;
         while(_loc2_ < aImageList[_loc3_])
         {
            this["mcLoader" + this._nImages] = new MovieClipLoader();
            this["oListener" + this._nImages] = new Object();
            this["mcLoader" + this._nImages].addListener(this["oListener" + this._nImages]);
            this["oListener" + this._nImages].onLoadInit = function(target_mc)
            {
               target_mc._parent._parent._nLoadedImages++;
            };
            this._smcLoaderImgMov.createEmptyMovieClip("preloadImg" + this._nImages,this._nImages);
            this["mcLoader" + this._nImages].loadClip(mummy_3d_match.game.Main.getInstance()._smcMyStage.path_s + "ptep_images/Round0_" + _loc2_ + ".png",this._smcLoaderImgMov["preloadImg" + this._nImages]);
            this._nImages = this._nImages + 1;
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function getLoadedImageNum()
   {
      return this._nLoadedImages;
   }
}
