function stopIt()
{
   clearTimeout(smokeInt);
   var numFr = mc_smoke._currentframe;
   var i = 0;
   mc_smoke.onEnterFrame = function()
   {
      if(i > 0)
      {
         trace(i);
         trace(numFr + "  " + this._currentframe);
         if(this._parent.numFr != this._currentframe)
         {
            this.gotoAndStop(1);
            _parent._parent.smokeAni_mc = false;
         }
         delete this.onEnterFrame;
      }
      i++;
   };
}
function playIt()
{
   clearTimeout(smokeInt);
   smokeInt = setTimeout(this, "showSmoke", Math.random() * 2 * 1000 + 3000);
}
function showSmoke()
{
   trace("show");
   CLogger.trace("smokAni::showSmoke: smokeAni_mc=" + _parent._parent.smokeAni_mc);
   if(!_parent._parent.smokeAni_mc || _parent._parent.smokeAni_mc == undefined)
   {
      _parent._parent.smokeAni_mc = true;
      mc_smoke.gotoAndPlay(1);
   }
   clearTimeout(smokeInt);
   smokeInt = setTimeout(this, "showSmoke", Math.random() * 2 * 1000 + 3000);
}
stop();
stopIt();
