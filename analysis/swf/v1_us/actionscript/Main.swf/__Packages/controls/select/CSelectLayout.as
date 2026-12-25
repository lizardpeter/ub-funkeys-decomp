class controls.select.CSelectLayout extends CPopup
{
   var _parent;
   var arrItems;
   var createEmptyMovieClip;
   var getNextHighestDepth;
   var id;
   var lay_id;
   var mcBg;
   var numLoadCnt;
   var popupMng_mc;
   function CSelectLayout()
   {
      super();
      this.popupMng_mc = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT")).popupMng_mc;
   }
   function initParam(arrLayout)
   {
      this.arrItems = new Array();
      var _loc5_ = (this.mcBg._width - 150 * arrLayout.length) / (arrLayout.length + 1);
      this.numLoadCnt = 0;
      var _loc3_ = 0;
      var _loc4_;
      var _loc2_;
      while(_loc3_ < arrLayout.length)
      {
         _loc4_ = flash.display.BitmapData.loadBitmap("room_" + _loc3_.toString());
         _loc2_ = this.createEmptyMovieClip("mc_" + _loc3_.toString(),this.getNextHighestDepth());
         _loc2_.attachBitmap(_loc4_,_loc2_.getNextHighestDepth());
         _loc2_._x = this.mcBg._x + _loc5_ + (_loc5_ + 150) * _loc3_;
         _loc2_._y = 275;
         _loc2_.id = _loc3_;
         _loc2_.onRelease = function()
         {
            this._parent.popupMng_mc.playClickSFX();
            this._parent.okObj.setLayout(this.id);
            this._parent.lay_id = this.id;
         };
         this.arrItems.push(_loc2_);
         _loc3_ = _loc3_ + 1;
      }
   }
   function clickOnOK(Void)
   {
      if(this.lay_id != null)
      {
         super.clickOnOK();
      }
   }
}
