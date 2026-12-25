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
function openPage(page)
{
   CLogger.trace("openPage:: " + page);
   if(page == null || page == "")
   {
      return;
   }
   container_mc.content_mc.removeMovieClip();
   container_mc.attachMovie(page, "content_mc", 1);
   slider_step = (container_mc.content_mc._height - (slider_max_y - slider_min_y)) / (slider_max_y - slider_min_y);
   slider_step = slider_step < 0.05 ? 0 : slider_step;
   knob_mc._y = slider_min_y;
}
function onSliderPress(Void)
{
   CLogger.trace("onSliderPress:: " + this);
   var _loc2_ = knob_mc._x;
   knob_mc.startDrag(false, _loc2_, slider_min_y, _loc2_, slider_max_y);
   this.onMouseMove = mx.utils.Delegate.create(this, onSliderMove);
}
function onSliderRelease(Void)
{
   CLogger.trace("onSliderRelease:: " + this);
   this.stopDrag();
   delete this.onMouseMove;
}
function onSliderMove(Void)
{
   CLogger.trace("onSliderMove:: " + this);
   container_mc.content_mc._y = 0 - (knob_mc._y - slider_min_y) * slider_step;
}
var aLabels = new Array();
this.onEnterFrame = function()
{
   if(this.getBytesTotal() == this.getBytesLoaded() && this._width > 0)
   {
      this._parent._parent.code_mc.onPageLoaded(this);
      this.onEnterFrame = null;
   }
};
var slider_min_y = knob_mc._y;
var slider_max_y = 476;
var slider_step = 1;
knob_mc._btn.onPress = mx.utils.Delegate.create(this, this.onSliderPress);
knob_mc._btn.onRelease = mx.utils.Delegate.create(this, this.onSliderRelease);
knob_mc._btn.onReleaseOutside = mx.utils.Delegate.create(this, this.onSliderRelease);
setDefaultFont(this.title_txt);
this.title_txt.text = "SELECT A HELP CATEGORY:";
openPage("contents");
