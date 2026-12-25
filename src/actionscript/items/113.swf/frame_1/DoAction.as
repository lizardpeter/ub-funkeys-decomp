function fillBm(__obj)
{
   CLogger.trace(__obj.fill_str);
   if(__obj == null)
   {
      return;
   }
   var _loc4_ = String(__obj.fill_str);
   this.fill_bmpd = flash.display.BitmapData.loadBitmap(_loc4_);
   var _loc3_ = this.createEmptyMovieClip("container_mc", this.getNextHighestDepth());
   _loc3_.attachBitmap(fill_bmpd, 1);
   _loc3_.beginBitmapFill(fill_bmpd, <flash.geom.Matrix>(__obj.matrix_obj), true, true);
   _loc3_.lineTo(0, __obj.height_num);
   _loc3_.lineTo(__obj.width_num, __obj.height_num);
   _loc3_.lineTo(__obj.width_num, 0);
   _loc3_.lineTo(0, 0);
   __obj.ovner_mc._visible = true;
}
stop();
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() >= this.getBytesTotal())
   {
      this.fillBm(this._parent.init_obj);
      delete this.onEnterFrame;
   }
};
