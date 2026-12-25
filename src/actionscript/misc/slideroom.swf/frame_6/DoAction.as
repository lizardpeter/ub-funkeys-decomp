function initialized()
{
   this._parent.ready();
   _global.setTimeout(this, "gotoAndStop", 1000, "ready");
}
this.root = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT"));
stop();
if(this.xmlData == undefined || this.xmlData.toString().length == 0)
{
   CLogger.trace("xmlData No = " + xmlData);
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
   CLogger.trace("xmlData OK= " + xmlData);
   this.gameroom_mc.setData(this.xmlData, this.xmlAccess);
}
this.container = this.gameroom_mc;
