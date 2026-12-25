function clickOnOk(Void)
{
   this._parent.sfxClick.playSound(1);
   this.removeMovieClip();
}
function initScroll(Void)
{
   slider_mc._visible = false;
   sliderBg_mc._visible = false;
   start_x = slider_mc._x;
   min_y = 433;
   max_y = 181;
   sl_length = min_y - max_y;
   slider_mc._y = max_y;
   slider_mc.onPress = utils.delegate.DelegateX.create(this, onSliderPress);
   slider_mc.onRelease = utils.delegate.DelegateX.create(this, onSliderRelease);
   slider_mc.onReleaseOutside = utils.delegate.DelegateX.create(this, onSliderRelease);
   _global.setTimeout(this, "refreshSlider", 50);
}
function refreshSlider(Void)
{
   slider_mc._visible = info_txt.maxscroll > 1;
   sliderBg_mc._visible = info_txt.maxscroll > 1;
}
function onSliderPress(Void)
{
   slider_mc.startDrag(false, start_x, min_y, start_x, max_y);
   this.onMouseMove = utils.delegate.DelegateX.create(this, onSliderMove);
}
function onSliderMove(Void)
{
   var _loc2_ = sl_length / (info_txt.maxscroll - 1);
   var _loc1_ = Math.abs(min_y - sl_length - slider_mc._y);
   info_txt.scroll = Math.round(_loc1_ / _loc2_) + 1;
}
function onSliderRelease(Void)
{
   slider_mc.stopDrag();
   delete this.onMouseMove;
}
function setLabelForMe(__btn, __txt)
{
   setDefaultFont(__txt);
   var _loc1_ = String(__btn).split(".");
   var _loc2_ = _loc1_[_loc1_.length - 1];
   if(aLabels[_loc2_] != null)
   {
      __txt.text = aLabels[_loc2_];
   }
}
function setDefaultFont(__txt)
{
   var _loc1_ = __txt.getTextFormat();
   _loc1_.font = "DefFont_b";
   __txt.setTextFormat(_loc1_);
   __txt.setNewTextFormat(_loc1_);
   __txt.embedFonts = true;
   false;
}
var aLabels = new Array();
aLabels.ok_btn = "OK";
setDefaultFont(info_txt);
info_txt.text = oParams.data.info;
var start_x;
var min_y;
var max_y;
var sl_length;
initScroll();
back_btn.useHandCursor = false;
