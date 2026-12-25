class controls.popup.trunk.CPaintPreview extends MovieClip
{
   var fill_mc;
   var isVisible;
   var itemData;
   function CPaintPreview()
   {
      super();
      this.isVisible = this.fill_mc._visible;
      this.init();
   }
   function init(Void)
   {
      if(this.itemData == null)
      {
         return undefined;
      }
      if(this.itemData.fill.substr(0,2) == "0x")
      {
         this.fillByPaint(parseInt(this.itemData.fill));
      }
      else
      {
         this.fill_mc.init_obj = {fill_str:this.itemData.sid,width_num:200,height_num:100,matrix_obj:new flash.geom.Matrix(),ovner_mc:this._parent};
         this.fill_mc.createEmptyMovieClip("bmp_fill_mc",1).loadMovie(String(utils.storages.CStaticStorage.getData("PATH_ITEMS")) + this.itemData.fill);
      }
   }
   function fillByPaint(nColor)
   {
      this.fill_mc.beginFill(nColor,100);
      this.fill_mc.lineTo(200,0);
      this.fill_mc.lineTo(200,200);
      this.fill_mc.lineTo(0,200);
      this.fill_mc.lineTo(0,0);
      this.fill_mc.endFill();
   }
}
