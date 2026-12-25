stop();
this.door_btn._visible = false;
this.door1_btn._visible = false;
this.door2_btn._visible = false;
this.door3_btn._visible = false;
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() >= getBytesTotal())
   {
      this._parent.loaded();
      this.gotoAndStop("init");
      delete this.onEnterFrame;
   }
};
