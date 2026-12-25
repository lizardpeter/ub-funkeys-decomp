class controls.popup.library.CLibraryPopUp extends MovieClip
{
   var _sb;
   var bg_mc;
   var bitty_list_arr;
   var bitty_sp;
   var close_btn;
   var loader_mc;
   var message_cls;
   var msg_txt;
   var obj;
   var onMouseMove;
   var owner;
   var popUp_cl;
   var press_bln;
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
      this.owner = this._parent._parent;
      this.popUp_cl = this.root.popupMng_mc;
      this.message_cls = this.root.MsgMng;
      this._sb._visible = false;
      this.press_bln = false;
      this.bitty_list_arr = new Array();
      this.bitty_sp.contentPath = "image_loader_mc";
      this.loader_mc = this.bitty_sp.spContentHolder;
      this.bitty_sp.border_mc._alpha = 0;
      var _loc3_ = this.root.DataMng.getFunkeysAll();
      var _loc4_ = 0;
      for(var _loc7_ in _loc3_)
      {
         if(_loc3_[_loc7_].mega == true)
         {
            this.addHead(_loc3_[_loc7_],0);
            _loc4_ = _loc4_ + 1;
            break;
         }
      }
      var _loc5_ = new Array("1","2","3","3.05","3.1","3.2","4","5");
      var _loc6_ = 0;
      while(_loc6_ < _loc5_.length)
      {
         for(_loc7_ in _loc3_)
         {
            if(_loc3_[_loc7_].series == _loc5_[_loc6_] && _loc3_[_loc7_].rarity == "0" && _loc3_[_loc7_].special == "0" && _loc3_[_loc7_].mega == false)
            {
               this.addHead(_loc3_[_loc7_],_loc4_);
               _loc4_ = _loc4_ + 1;
            }
         }
         _loc6_ = _loc6_ + 1;
      }
      _loc6_ = 0;
      while(_loc6_ < _loc5_.length)
      {
         for(_loc7_ in _loc3_)
         {
            if(_loc3_[_loc7_].series == _loc5_[_loc6_] && _loc3_[_loc7_].special != "0")
            {
               this.addHead(_loc3_[_loc7_],_loc4_);
               _loc4_ = _loc4_ + 1;
            }
         }
         _loc6_ = _loc6_ + 1;
      }
      this.addHead(null,_loc4_);
      _global.setTimeout(this,"onBittyLoad",300);
      this.initEvents();
   }
   function addHead(__obj, __cnt)
   {
      var _loc2_ = this.loader_mc.createEmptyMovieClip("bitty" + __cnt.toString(),__cnt + 10);
      var _loc4_;
      if(__obj != null)
      {
         _loc4_ = _loc2_.createEmptyMovieClip("container_mc",10);
         _loc4_.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_BITTY","")) + __obj.url);
         _loc2_.obj = __obj;
         _loc2_.owner = this;
         _loc2_.onPress = this.onPressBitty;
         this.bitty_list_arr.push(_loc2_);
      }
      else
      {
         _loc2_.createTextField("_txt",1,0,0,10,1);
      }
      _loc2_._x = 12;
      _loc2_._y = 10 + 63 * __cnt;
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
      var _loc4_;
      var _loc3_;
      while(_loc2_ < this.bitty_list_arr.length)
      {
         _loc4_ = this.bitty_list_arr[_loc2_];
         _loc3_ = this.bitty_list_arr[_loc2_ - 1];
         _loc4_.container_mc.gotoAndStop("headlib");
         _loc4_._y = _loc3_ != null ? _loc3_._y + _loc3_._height + 8 : 10;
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
      if(!this.owner.press_bln)
      {
         return undefined;
      }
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
      CLogger.trace("CLibraryPopUp::onChangeScrollPane: " + obj.name);
      this.press_bln = false;
      this.popUp_cl.playClickSFX();
      var _loc5_ = this.bg_mc.mc != null ? "mc1" : "mc";
      var _loc6_ = this.bg_mc.createEmptyMovieClip(_loc5_,this.bg_mc.getNextHighestDepth());
      this.bg_mc.name = _loc5_;
      _loc6_.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + "codex/" + obj.codex + ".png");
      _global.setTimeout(this,"onCodexPageLoaded",300,_loc5_);
      var _loc4_;
      if(obj.name.toUpperCase() == "U.B.")
      {
         _loc4_ = this.message_cls.getMsgById("ub_name");
         if(_loc4_ == "")
         {
            _loc4_ = "FUNKEYS";
         }
         this.msg_txt.text = _loc4_ + ":" + "\n\n" + obj.description;
      }
      else
      {
         this.msg_txt.text = obj.name != null ? obj.name.toUpperCase() + ":" + "\n\n" + obj.description : "";
      }
      this.msg_txt.scroll = 0;
      this._sb._visible = this.msg_txt.maxscroll > 1;
   }
   function onCodexPageLoaded()
   {
      this.press_bln = true;
      if(this.bg_mc.name == "mc")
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
      CLogger.trace("CLibraryPopUp::onSliderPress: ");
      var _loc2_ = this.slider_mc._x;
      var _loc3_ = this.slider_max_y;
      this.slider_mc.startDrag(false,_loc2_,this.bitty_sp._y,_loc2_,_loc3_);
      this.onMouseMove = mx.utils.Delegate.create(this,this.onSliderMove);
   }
   function onSliderRelease(Void)
   {
      CLogger.trace("CLibraryPopUp::onSliderRelease: ");
      this.stopDrag();
      delete this.onMouseMove;
   }
   function onSliderMove(Void)
   {
      CLogger.trace("CLibraryPopUp::onSliderMove: ");
      var _loc3_ = this.bitty_sp.maxVPosition / (this.slider_max_y - this.slider_mix_y);
      var _loc2_ = this.slider_mc._y < this.slider_max_y - 1 ? (this.slider_mc._y - this.slider_mix_y) * _loc3_ : this.bitty_sp.maxVPosition;
      this.bitty_sp.vPosition = _loc2_;
   }
   function showWindow(Void)
   {
      CLogger.trace("CLibraryPopUp::showWindow ");
      this.initialize();
      this._visible = true;
   }
   function onCloseBtnClick(Void)
   {
      CLogger.trace("CLibraryPopUp::onCloseBtnClick " + this.owner);
      this.popUp_cl.playClickSFX();
      this.owner.gameroom_mc.closeBook();
   }
}
