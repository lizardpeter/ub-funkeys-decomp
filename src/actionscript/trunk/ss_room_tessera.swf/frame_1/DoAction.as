function Preload(Void)
{
   if(_parent != undefined || _parent != null)
   {
      if(getBytesLoaded() == getBytesTotal())
      {
         delete loading.onEnterFrame;
         loading.removeMovieClip();
         this.gotoAndStop("title");
      }
   }
   var _loc3_ = Math.round(getBytesLoaded() * 100 / getBytesTotal());
   tfStatus.text = "LOADING " + _loc3_ + "%";
   mcLoadBar._xscale = _loc3_;
}
stop();
this.createEmptyMovieClip("loading", 100);
loading.onEnterFrame = mx.utils.Delegate.create(this, Preload);
MovieClip.prototype.tabEnabled = false;
Button.prototype.tabEnabled = false;
this._focusrect = false;
Stage.showMenu = false;
_root.menu.hide();
System.security.allowDomain(domainToAllow);
System.security.allowDomain("http://freeplay.gamedek.com/");
var gameWidth = 635;
var gameHeight = 465;
