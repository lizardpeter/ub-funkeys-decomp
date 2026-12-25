class controls.bmpdLoader.CBmDataLoader
{
   var container;
   var matrix;
   var numHeigth;
   var numWidth;
   var owner;
   var strUrl;
   function CBmDataLoader(objOwner, strPatern, numW, numH, matrix)
   {
      this.owner = objOwner;
      this.strUrl = utils.storages.CStaticStorage.getData("PATH_ITEMS") + strPatern;
      this.numWidth = numW;
      this.numHeigth = numH;
      this.matrix = matrix;
      this.createNewBmpd();
   }
   function createNewBmpd(Void)
   {
      var _loc3_ = new Object();
      _loc3_.onLoadInit = mx.utils.Delegate.create(this,this.onLoadClipInit);
      var _loc2_ = new MovieClipLoader();
      _loc2_.addListener(_loc3_);
      this.container = this.owner.createEmptyMovieClip("container",this.owner.getNextHighestDepth());
      _loc2_.loadClip(this.strUrl,this.container);
   }
   function onLoadClipInit(Void)
   {
      var bmpd = new flash.display.BitmapData(this.owner._width,this.owner._height,true);
      var bmp_fill_mc = this.owner;
      var numWidthM = this.numWidth;
      var numHeightM = this.numHeigth;
      var matrix = this.matrix;
      bmpd.draw(bmp_fill_mc.container);
      with(bmp_fill_mc)
      {
         repeat = true;
         smoothing = true;
         beginBitmapFill(bmpd,matrix,repeat,smoothing);
         lineTo(0,numHeightM);
         lineTo(numWidthM,numHeightM);
         lineTo(numWidthM,0);
         lineTo(0,0);
         endFill();
      }
      this.container._visible = false;
   }
}
