class controls.popup.milestone.CMilestonePopUp extends CPopup
{
   var _visible;
   var attachMovie;
   var currentSlide_num;
   var getNextHighestDepth;
   var id;
   var intro_sfx;
   var msg_txt;
   var objDataSet;
   var scenario;
   var slideLoader_mc;
   var sliders_arr;
   var timeInterval_num;
   var zone;
   function CMilestonePopUp()
   {
      super();
      _global.setTimeout(this,"initialize",100);
   }
   function initialize(Void)
   {
      CLogger.trace("CMilestonePopUp:: " + this.id);
      this.timeInterval_num = 10000;
      this.objDataSet = utils.storages.dataSet.CDataSet(utils.storages.CStaticStorage.getData("GAME_DATA"));
      var _loc3_ = this.objDataSet.getMilestoneData(this.id).slider_arr;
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
      CLogger.trace(this.sliders_arr);
      this.initSound();
      this.msg_txt.setStyle("color",16777215);
      this.msg_txt.setStyle("fontSize",14);
      this.msg_txt.setStyle("fontFamily","Kid Kosmic");
      this.msg_txt.setStyle("fontWeight","none");
      this.msg_txt.border_mc._alpha = 0;
      this.msg_txt.boundingBox_mc._alpha = 0;
      this.msg_txt.label.selectable = false;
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
      this.intro_sfx.init("ms_i");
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
      var _loc4_ = this.getCurrentSlider();
      this.slideLoader_mc.container_mc.removeMovieClip();
      this.slideLoader_mc.createEmptyMovieClip("container_mc",10);
      this.slideLoader_mc.container_mc.loadMovie(utils.storages.CStaticStorage.getData("PATH_MILESTONE").toString() + _loc4_.url);
      this.setMessage(_loc4_.mes,true);
      var _loc3_ = "voiceSfx_" + _loc4_.ord.toString() + "mc";
      if(this.currentSlide_num == 0)
      {
         _global.setTimeout(this[_loc3_],"playSound",6000,1);
      }
      else
      {
         this[_loc3_].playSound(1);
      }
      this[_loc3_].getSound().onSoundComplete = mx.utils.Delegate.create(this,this.onCompliteSound);
      this.currentSlide_num = this.currentSlide_num + 1;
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
}
