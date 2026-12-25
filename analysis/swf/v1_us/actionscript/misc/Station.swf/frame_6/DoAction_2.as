function initialized()
{
   this._parent.ready();
   setTimeout(this,"gotoAndStop",1000,"ready");
}
stop();
if(this.xmlData == undefined || this.xmlData.toString().length == 0)
{
   this.onEnterFrame = function()
   {
      if(this.xmlData != undefined && this.xmlData.toString().length > 0)
      {
         this.station_mc.setData(this.xmlData,this.xmlAccess);
         delete this.onEnterFrame;
      }
   };
}
else
{
   this.station_mc.setData(this.xmlData);
}
this.container = this.station_mc;
this.door_btn._visible = false;
