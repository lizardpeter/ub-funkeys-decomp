class controls.menu.elements.CFillObject
{
   var arr_object;
   var cb;
   var mcContainer;
   var mcFill;
   var objItem;
   var owner;
   var releaseEventFun;
   var root;
   var strLocation;
   function CFillObject(owner, _cb, relEventFun)
   {
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.owner = owner;
      this.cb = this.cb;
      this.releaseEventFun = relEventFun;
   }
   function createObject(item, location)
   {
      if(this.mcFill != null)
      {
         this.mcFill.removeMovieClip();
      }
      this.objItem = item;
      this.strLocation = location;
      this.mcFill = this.owner.createEmptyMovieClip("mcFill" + this.owner.getNextHighestDepth().toString(),500030);
      this.mcFill._visible = false;
      this.mcContainer = this.mcFill.createEmptyMovieClip("mcContainer",this.mcFill.getNextHighestDepth());
      this.mcContainer._x = item.offsetx;
      this.mcContainer._y = item.offsety;
      var _loc2_ = item.fill;
      if(_loc2_.substr(0,2) == "0x")
      {
         _loc2_ = item.iconurl;
         this.mcContainer._x = -20;
         this.mcContainer._y = -20;
      }
      this.loadItemImage(utils.storages.CStaticStorage.getData("PATH_ITEMS") + _loc2_);
      this.mcFill._x = this.owner._xmouse;
      this.mcFill._y = this.owner._ymouse;
      this.mcFill._visible = true;
      this.mcFill.onMouseMove = mx.utils.Delegate.create(this,this.objectMouseMove);
      this.mcFill.onMouseUp = mx.utils.Delegate.create(this,this.onReleaseFunction);
   }
   function loadItemImage(url)
   {
      this.mcFill._visible = false;
      this.mcContainer.loadMovie(url);
      this.mcFill.onEnterFrame = mx.utils.Delegate.create(this,this.onEnterFrameFunction);
   }
   function onEnterFrameFunction(Void)
   {
      if(this.mcContainer.getBytesLoaded() >= this.mcContainer.getBytesTotal() && this.mcContainer._width > 0)
      {
         this.onLoadItemImage();
         delete this.mcFill.onEnterFrame;
      }
   }
   function onLoadItemImage(Void)
   {
      if(this.objItem.fill.substr(0,2) == "0x")
      {
         this.mcFill.hColor = this.objItem.fill;
         this.mcContainer.gotoAndStop("brush");
         _root.cursor_mc.setActive(false);
         Mouse.hide();
      }
      else
      {
         this.mcContainer.gotoAndStop(this.objItem.frame);
      }
      this.mcFill._visible = true;
   }
   function getMcFill(Void)
   {
      return this.mcFill;
   }
   function getArrMcFill(Void)
   {
      return this.arr_object;
   }
   function getItem(Void)
   {
      return this.objItem;
   }
   function deleteObgect(Void)
   {
      this.mcFill._visible = false;
      this.mcFill.removeMovieClip();
      this.mcFill = null;
   }
   function objectMouseMove(Void)
   {
      this.mcFill._x = this.owner._xmouse;
      this.mcFill._y = this.owner._ymouse;
      var _loc2_ = 0;
      while(_loc2_ < this.arr_object.length)
      {
         this.arr_object[_loc2_]._x = this.owner._xmouse + this.arr_object[_loc2_].osx;
         this.arr_object[_loc2_]._y = this.owner._ymouse + this.arr_object[_loc2_].osy;
         _loc2_ = _loc2_ + 1;
      }
      var _loc3_ = this.owner.toolBar_mc.getRBin();
      if(_loc3_ == null)
      {
         return undefined;
      }
      var _loc4_;
      if(_loc3_.hitTest(this.mcFill._x,this.mcFill._y,true))
      {
         _loc3_.mcOwer.gotoAndStop(2);
         _loc4_ = this.owner.MsgMng.getMsgById("btn_res");
         this.owner.toolBar_mc.showMessage(_loc4_);
      }
      else
      {
         _loc3_.mcOwer.gotoAndStop(1);
         this.owner.toolBar_mc.showMessage("");
      }
   }
   function onReleaseFunction(Void)
   {
      if(this.releaseEventFun == null)
      {
         delete this.mcFill.onMouseMove;
         delete this.mcFill.onMouseUp;
         _root.cursor_mc.setActive(true);
      }
      this.owner[this.releaseEventFun];
      this.cb.dispatchEvent({type:"releaseComponent"});
      var _loc3_ = MovieClip(utils.storages.CStaticStorage.getData("livRoom_mc"));
      var _loc4_ = MovieClip(utils.storages.CStaticStorage.getData("garage_mc"));
      if(_loc3_ != null)
      {
         _loc3_.onReleaseFillObject();
      }
      else if(_loc4_ != null)
      {
         _loc4_.onReleaseFillObject();
      }
   }
   function onPressFunction(Void)
   {
   }
}
