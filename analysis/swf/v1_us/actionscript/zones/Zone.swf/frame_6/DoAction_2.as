function initialized()
{
   stream_ns.close();
   this._parent.ready();
   this.gotoAndStop("ready");
}
stop();
this.zone_mc.sId = this.sId;
this.zone_mc.sFromZone = this.sFromZone;
if(this.xmlData == undefined || this.xmlData.toString().length == 0)
{
   this.onEnterFrame = function()
   {
      if(this.xmlData != undefined && this.xmlData.toString().length > 0)
      {
         this.zone_mc.setData(this.xmlData);
         delete this.onEnterFrame;
      }
   };
}
else
{
   this.zone_mc.setData(this.xmlData);
}
