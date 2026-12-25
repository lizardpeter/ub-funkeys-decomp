function initialized()
{
   this._parent.ready();
   _global.setTimeout(this,"gotoAndStop",500,"ready");
}
stop();
if(this.xmlData == undefined || this.xmlData.toString().length == 0)
{
   this.onEnterFrame = function()
   {
      if(this.xmlData != undefined && this.xmlData.toString().length > 0)
      {
         this.gameroom_mc.setData(this.xmlData);
         this.gameroom_mc.setAccess(this.xmlAccess);
         delete this.onEnterFrame;
      }
   };
}
else
{
   this.gameroom_mc.setData(this.xmlData,this.xmlAccess);
}
this.container = this.gameroom_mc;
