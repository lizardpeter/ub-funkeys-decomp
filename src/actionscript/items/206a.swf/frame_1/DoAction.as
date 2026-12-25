function fillBm()
{
   CLogger.trace("!!!!! __obj   = " + __obj);
   __obj = this._parent.init_obj;
   if(__obj == null)
   {
      return;
   }
   var _loc3_ = String(__obj.fill_str);
   this.fill_bmpd = flash.display.BitmapData.loadBitmap(_loc3_);
   CLogger.trace("!!!!!    = " + _loc3_);
   var _loc2_ = this.createEmptyMovieClip("container_mc", this.getNextHighestDepth());
   _loc2_.attachBitmap(fill_bmpd, 1);
   _loc2_.beginBitmapFill(fill_bmpd, <flash.geom.Matrix>(__obj.matrix_obj), true, true);
   _loc2_.lineTo(0, __obj.height_num);
   _loc2_.lineTo(__obj.width_num, __obj.height_num);
   _loc2_.lineTo(__obj.width_num, 0);
   _loc2_.lineTo(0, 0);
   __obj.ovner_mc._visible = true;
}
stop();
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() >= this.getBytesTotal())
   {
      this.fillBm();
      delete this.onEnterFrame;
   }
};
