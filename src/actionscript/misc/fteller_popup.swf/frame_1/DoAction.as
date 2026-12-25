function init()
{
   this._x = 93;
   this._y = 180;
   this._parent.close_btn._x = 640.5;
   this._parent.close_btn._y = 201.5;
   this._parent._parent._parent.Comm.loadData("system", "fteller");
}
function setData(__xml)
{
   var _loc2_ = random(__xml.childNodes.length);
   this.screen_mc.mes_str = __xml.childNodes[_loc2_].attributes.txt;
}
function startPrediction(__mc)
{
   this.main_mc = __mc;
   this.screen_mc.play();
   _global.setTimeout(this, "onCloseClick", 15000);
}
function onCloseClick()
{
   this.main_mc.play();
   this._parent._parent.closePopup(this._parent);
}
var main_mc;
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() >= getBytesTotal())
   {
      this.init();
      delete this.onEnterFrame;
   }
};
