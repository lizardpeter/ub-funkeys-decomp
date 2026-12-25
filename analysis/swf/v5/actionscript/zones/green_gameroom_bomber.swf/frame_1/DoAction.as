function playIt()
{
   this.mc_anim.gotoAndStop(1);
}
function stopIt()
{
   this.mc_anim.gotoAndStop(2);
}
stop();
this.door_btn._visible = false;
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() >= getBytesTotal())
   {
      this._parent.loaded();
      this.gotoAndStop("init");
      delete this.onEnterFrame;
   }
};
stopIt();
