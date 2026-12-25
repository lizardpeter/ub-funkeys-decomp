class controls.popup.milestone.CMilestonePopUp extends CPopup
{
   var _visible;
   var attachMovie;
   var clickOnOK;
   var currentSlide_num;
   var getNextHighestDepth;
   var id;
   var intro_sfx;
   var length;
   var max_y;
   var min_y;
   var msg_txt;
   var onMouseMove;
   var root;
   var s_x;
   var scenario;
   var setMessage;
   var slideLoader_mc;
   var sliderBg_mc;
   var slider_mc;
   var sliders_arr;
   var zone;
   function CMilestonePopUp()
   {
      super();
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this._visible = false;
      _global.setTimeout(this,"initialize",100);
   }
   function initialize(Void)
   {
      this.slider_mc._visible = false;
      this.sliderBg_mc._visible = false;
      this.s_x = this.slider_mc._x;
      this.min_y = 534;
      this.max_y = 467;
      this.length = this.min_y - this.max_y;
      this.slider_mc.onPress = utils.delegate.DelegateX.create(this,this.onSliderPress);
      this.slider_mc.onRelease = utils.delegate.DelegateX.create(this,this.onSliderRelease);
      this.slider_mc.onReleaseOutside = utils.delegate.DelegateX.create(this,this.onSliderRelease);
      var _loc3_ = this.root.DataMng.getMilestoneData(this.id).slider_arr;
      this.sliders_arr = new Array();
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         if(_loc3_[_loc2_].zone.toLowerCase() == this.zone.toLowerCase())
         {
            this.sliders_arr.push(_loc3_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
      this.initSound();
      if(this.sliders_arr.length > 0)
      {
         this._visible = true;
      }
      else
      {
         this.clickOnClose();
      }
      this.currentSlide_num = 0;
      this.intro_sfx.playSound(1);
      this.nextSlide();
   }
   function initSound(Void)
   {
      this.attachMovie("soundfx_mc","intro_sfx",this.getNextHighestDepth());
      if(String(utils.storages.CStaticStorage.getData("ZONE_ID")).toLowerCase() == "island")
      {
         this.intro_sfx.init("ms_i_island");
      }
      else
      {
         this.intro_sfx.init("ms_i");
      }
      var _loc4_ = this.sliders_arr.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_)
      {
         _loc3_ = "voiceSfx_" + _loc2_.toString() + "mc";
         this.attachMovie("soundfx_mc",_loc3_,this.getNextHighestDepth());
         this[_loc3_].init(this.sliders_arr[_loc2_].voice);
         _loc2_ = _loc2_ + 1;
      }
   }
   function nextSlide(Void)
   {
      if(this.currentSlide_num == this.sliders_arr.length)
      {
         this.clickOnClose("time");
         return undefined;
      }
      var _loc3_ = this.getCurrentSlider();
      if(this.slideLoader_mc.url_str != _loc3_.url)
      {
         this.slideLoader_mc.url_str = _loc3_.url;
         this.slideLoader_mc.container_mc.removeMovieClip();
         this.slideLoader_mc.createEmptyMovieClip("container_mc",10);
         this.slideLoader_mc.container_mc.loadMovie(utils.storages.CStaticStorage.getData("PATH_MILESTONE").toString() + _loc3_.url);
      }
      this.msg_txt.text = "";
      this.setMessage(_loc3_.mes,true);
      this.slider_mc._y = this.max_y;
      this.msg_txt.scroll = 0;
      this.slider_mc._visible = this.msg_txt.maxscroll > 1;
      this.sliderBg_mc._visible = this.msg_txt.maxscroll > 1;
      var _loc4_ = "voiceSfx_" + _loc3_.ord.toString() + "mc";
      if(this.currentSlide_num == 0)
      {
         _global.setTimeout(this,"playSound",6000,_loc4_);
      }
      else
      {
         this.playSound(_loc4_);
      }
   }
   function playSound(__name)
   {
      var _loc3_ = this[__name];
      _loc3_.playSound(1);
      if(utils.storages.CStaticStorage.getData("LOC") != null)
      {
         _loc3_.getSound().setVolume(0);
      }
      _global.setTimeout(this,"onCompliteSound",this.getCurrentSlider().time * 1000);
      this.currentSlide_num++;
   }
   function onCompliteSound(Void)
   {
      if(this.scenario != null)
      {
         this.currentSlide_num = this.sliders_arr.length;
      }
      this.nextSlide();
   }
   function getCurrentSlider(Void)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.sliders_arr.length)
      {
         if(this.sliders_arr[_loc2_].ord == this.currentSlide_num)
         {
            return this.sliders_arr[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return this.sliders_arr[this.currentSlide_num];
   }
   function clickOnClose(__type)
   {
      this.clickOnOK(__type);
   }
   function onSliderPress(Void)
   {
      this.slider_mc.startDrag(false,this.s_x,this.min_y,this.s_x,this.max_y);
      this.onMouseMove = utils.delegate.DelegateX.create(this,this.onSliderMove);
   }
   function onSliderMove(Void)
   {
      var _loc3_ = this.length / (this.msg_txt.maxscroll - 1);
      var _loc2_ = Math.abs(this.min_y - this.length - this.slider_mc._y);
      this.msg_txt.scroll = Math.round(_loc2_ / _loc3_) + 1;
   }
   function onSliderRelease(Void)
   {
      this.slider_mc.stopDrag();
      delete this.onMouseMove;
   }
}
