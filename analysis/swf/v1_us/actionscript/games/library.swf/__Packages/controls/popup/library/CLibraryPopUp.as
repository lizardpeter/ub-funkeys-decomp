class controls.popup.library.CLibraryPopUp extends MovieClip
{
   var bg_mc;
   var bitty_list_arr;
   var bitty_sp;
   var close_btn;
   var des_txt;
   var loader_mc;
   var obj;
   var objDataSet;
   var onMouseMove;
   var owner;
   var popUp_cl;
   var root;
   var slider_max_y;
   var slider_mc;
   var slider_mix_y;
   function CLibraryPopUp()
   {
      super();
   }
   function initialize(Void)
   {
      if(this.owner != null)
      {
         return undefined;
      }
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.owner = this._parent;
      this.objDataSet = this.owner.gameroom_mc.objDataSet;
      this.popUp_cl = this.root.popupMng_mc;
      this.bitty_list_arr = new Array();
      this.des_txt.setStyle("color",8414034);
      this.des_txt.setStyle("fontSize",9);
      this.des_txt.setStyle("fontFamily","Kid Kosmic");
      this.des_txt.setStyle("fontWeight","none");
      this.des_txt.border_mc._alpha = 0;
      this.des_txt.boundingBox_mc._alpha = 0;
      this.des_txt.label.selectable = false;
      this.bitty_sp.contentPath = "image_laoder_mc";
      this.loader_mc = this.bitty_sp.spContentHolder;
      this.bitty_sp.border_mc._alpha = 0;
      var _loc3_ = this.objDataSet.getBittiesAll();
      var _loc4_ = 0;
      for(var _loc5_ in _loc3_)
      {
         if(_loc3_[_loc5_].mega == true)
         {
            this.addHead(_loc3_[_loc5_],0);
            _loc4_ = _loc4_ + 1;
            break;
         }
      }
      for(_loc5_ in _loc3_)
      {
         if(_loc3_[_loc5_].series == "1" && _loc3_[_loc5_].rarity == "0" && _loc3_[_loc5_].mega == false)
         {
            this.addHead(_loc3_[_loc5_],_loc4_);
            _loc4_ = _loc4_ + 1;
         }
      }
      for(_loc5_ in _loc3_)
      {
         if(_loc3_[_loc5_].series == "2" && _loc3_[_loc5_].rarity == "0" && _loc3_[_loc5_].mega == false)
         {
            this.addHead(_loc3_[_loc5_],_loc4_);
            _loc4_ = _loc4_ + 1;
         }
      }
      _global.setTimeout(this,"onBittyLoad",300);
      this.initEvents();
   }
   function addHead(__obj, __cnt)
   {
      var _loc2_ = this.loader_mc.createEmptyMovieClip("bitty" + __cnt.toString(),__cnt + 10);
      var _loc4_ = _loc2_.createEmptyMovieClip("container_mc",10);
      _loc4_.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_BITTY","")) + __obj.url);
      _loc2_.obj = __obj;
      _loc2_.owner = this;
      _loc2_.onPress = this.onPressBitty;
      _loc2_._x = 12;
      _loc2_._y = 10 + 65 * __cnt;
      this.bitty_list_arr.push(_loc2_);
   }
   function initEvents(Void)
   {
      this.slider_mc._btn.onPress = mx.utils.Delegate.create(this,this.onSliderPress);
      this.slider_mc._btn.onRelease = mx.utils.Delegate.create(this,this.onSliderRelease);
      this.slider_mc._btn.onReleaseOutside = mx.utils.Delegate.create(this,this.onSliderRelease);
      this.close_btn.onRelease = mx.utils.Delegate.create(this,this.onCloseBtnClick);
   }
   function onBittyLoad(Void)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.bitty_list_arr.length)
      {
         this.bitty_list_arr[_loc2_].container_mc.gotoAndStop("headlib");
         _loc2_ = _loc2_ + 1;
      }
      this.bitty_sp.onComplete();
      this.bitty_sp.vScroller._visible = false;
      this.slider_mix_y = this.bitty_sp._y;
      this.slider_max_y = this.bitty_sp.border_mc._height - this.slider_mc._height / 2;
      this.slider_mc._x = 83;
      this.slider_mc._y = this.bitty_sp._y;
      this.onChangeScrollPane(this.bitty_list_arr[0].obj);
      this.setSelection(this.bitty_list_arr[0]);
   }
   function onPressBitty(Void)
   {
      this.owner.onChangeScrollPane(this.obj);
      this.owner.setSelection(this);
   }
   function setSelection(__mc)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.bitty_list_arr.length)
      {
         this.bitty_list_arr[_loc2_].container_mc.gotoAndStop("headlib");
         _loc2_ = _loc2_ + 1;
      }
      __mc.container_mc.gotoAndStop("headlib_");
   }
   function onChangeScrollPane(obj)
   {
      this.popUp_cl.playClickSFX();
      var _loc3_ = this.bg_mc.mc == null ? "mc1" : "mc";
      var _loc5_ = flash.display.BitmapData.loadBitmap(obj.id);
      var _loc4_ = this.bg_mc.createEmptyMovieClip(_loc3_,this.getNextHighestDepth());
      _loc4_.attachBitmap(_loc5_,this.getNextHighestDepth());
      this.des_txt.vPosition = 0;
      if(obj.name.toUpperCase() == "U.B.")
      {
         this.des_txt.text = "Funkeys:\n\n" + obj.description;
      }
      else
      {
         this.des_txt.text = obj.name + ":" + "\n\n" + obj.description;
      }
      if(_loc3_ == "mc")
      {
         this.bg_mc.mc1.removeMovieClip();
      }
      else
      {
         this.bg_mc.mc.removeMovieClip();
      }
   }
   function onSliderPress(Void)
   {
      var _loc2_ = this.slider_mc._x;
      var _loc3_ = this.slider_max_y;
      this.slider_mc.startDrag(false,_loc2_,this.bitty_sp._y,_loc2_,_loc3_);
      this.onMouseMove = mx.utils.Delegate.create(this,this.onSliderMove);
   }
   function onSliderRelease(Void)
   {
      this.stopDrag();
      delete this.onMouseMove;
   }
   function onSliderMove(Void)
   {
      var _loc3_ = this.bitty_sp.maxVPosition / (this.slider_max_y - this.slider_mix_y);
      var _loc2_ = (this.slider_mc._y - this.slider_mix_y) * _loc3_;
      this.bitty_sp.vPosition = _loc2_;
   }
   function showWindow(Void)
   {
      this.initialize();
      this.des_txt.vPosition = 0;
      this._visible = true;
   }
   function onCloseBtnClick(Void)
   {
      this.popUp_cl.playClickSFX();
      this._visible = false;
   }
}
