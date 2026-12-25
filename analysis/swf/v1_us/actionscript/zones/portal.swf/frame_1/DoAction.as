function getPortalCrd(Void)
{
   crd = {x:this.door_btn._x,y:this.door_btn._y};
   localToGlobal(crd);
   return crd;
}
stop();
this.door1_btn.useHandCursor = false;
this.door2_btn.useHandCursor = false;
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() >= getBytesTotal())
   {
      if(this._parent != undefined)
      {
         this._parent.loaded();
         this.gotoAndStop("init");
      }
      delete this.onEnterFrame;
   }
};
this.door_btn.enabled = false;
