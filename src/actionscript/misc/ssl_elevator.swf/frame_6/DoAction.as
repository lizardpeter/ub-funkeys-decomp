function initialized()
{
   setTimeout(this, "ready", 3000);
}
function ready()
{
   this._parent.ready();
   this.loading_mc._visible = false;
}
stop();
this._parent.showLoadMessage(this.loading_mc.load_txt, "ssl_elevator_load");
if(this.oParams == null)
{
   this.onEnterFrame = function()
   {
      if(this.oParams != null)
      {
         this.container.setData(this.oParams);
         delete this.onEnterFrame;
      }
   };
}
else
{
   this.container.setData(this.oParams);
}
