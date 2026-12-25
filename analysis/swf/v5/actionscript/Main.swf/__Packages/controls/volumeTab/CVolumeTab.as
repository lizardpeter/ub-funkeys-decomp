class controls.volumeTab.CVolumeTab extends MovieClip
{
   var label_mus_txt;
   var label_offm_txt;
   var label_offs_txt;
   var label_sfx_txt;
   var length;
   var max_y;
   var mess_class;
   var min_y;
   var musSlider_mc;
   var mus_x;
   var owner;
   var sMng_class;
   var sfxSlider_mc;
   var sfx_x;
   var user_class;
   function CVolumeTab(Void)
   {
      super();
   }
   function init(__owner)
   {
      this.owner = __owner;
      this.user_class = __owner.owner.User;
      this.mess_class = __owner.owner.MsgMng;
      this.sMng_class = __owner.screenMng_mc;
      this.mus_x = this.musSlider_mc._x;
      this.sfx_x = this.sfxSlider_mc._x;
      this.min_y = 123;
      this.max_y = 33;
      this.length = this.min_y - this.max_y;
      this.setLabelStyle(this.label_mus_txt,10);
      this.setLabelStyle(this.label_sfx_txt,10);
      this.setLabelStyle(this.label_offm_txt,8);
      this.setLabelStyle(this.label_offs_txt,8);
      this.label_mus_txt.text = " " + this.mess_class.getMsgById("label_music");
      this.label_sfx_txt.text = " " + this.mess_class.getMsgById("label_sfx");
      this.label_offm_txt.text = " " + this.mess_class.getMsgById("label_off");
      this.label_offs_txt.text = " " + this.mess_class.getMsgById("label_off");
      this.initEvent();
      this.hide();
   }
   function setLabelStyle(__label, __size)
   {
      __label.setStyle("fontSize",__size);
      __label.setStyle("color",16777215);
      __label.setStyle("fontWeight","bold");
   }
   function show(Void)
   {
      var _loc2_ = this.user_class.getMusicVolume();
      this.musSlider_mc._y = this.calculateGetVolume(this.user_class.getMusicVolume());
      this.sfxSlider_mc._y = this.calculateGetVolume(this.user_class.getSoundFXVolume());
      this._visible = true;
   }
   function hide(Void)
   {
      this._visible = false;
   }
   function initEvent(Void)
   {
      this.musSlider_mc.onPress = mx.utils.Delegate.create(this,this.onMusSliderPress);
      this.sfxSlider_mc.onPress = mx.utils.Delegate.create(this,this.onSfxSliderPress);
      this.musSlider_mc.onRelease = mx.utils.Delegate.create(this,this.onMusSliderRelease);
      this.sfxSlider_mc.onRelease = mx.utils.Delegate.create(this,this.onSfxSliderRelease);
      this.musSlider_mc.onReleaseOutside = mx.utils.Delegate.create(this,this.onMusSliderRelease);
      this.sfxSlider_mc.onReleaseOutside = mx.utils.Delegate.create(this,this.onSfxSliderRelease);
   }
   function onMusSliderPress(Void)
   {
      this.musSlider_mc.startDrag(false,this.mus_x,this.min_y,this.mus_x,this.max_y);
   }
   function onSfxSliderPress(Void)
   {
      this.sfxSlider_mc.startDrag(false,this.sfx_x,this.min_y,this.sfx_x,this.max_y);
   }
   function onMusSliderRelease(Void)
   {
      this.musSlider_mc.stopDrag();
      var _loc2_ = this.calculateSetVolume(this.musSlider_mc._y);
      this.user_class.setMusicVolume(_loc2_);
   }
   function onSfxSliderRelease(Void)
   {
      this.sfxSlider_mc.stopDrag();
      var _loc2_ = this.calculateSetVolume(this.sfxSlider_mc._y);
      this.user_class.setSoundFXVolume(_loc2_);
   }
   function calculateSetVolume(slider_y)
   {
      var _loc2_ = this.max_y + this.length - slider_y;
      var _loc3_ = _loc2_ * 100 / this.length;
      return Math.round(_loc3_);
   }
   function calculateGetVolume(volume)
   {
      var _loc2_ = volume * this.length / 100;
      var _loc3_ = this.max_y + this.length - _loc2_;
      return Math.round(_loc3_);
   }
}
