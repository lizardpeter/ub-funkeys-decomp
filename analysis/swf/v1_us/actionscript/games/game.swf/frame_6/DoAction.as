function initialized()
{
   this._parent.ready();
   setTimeout(this,"gotoAndStop",500,"ready");
}
stop();
if(this.xmlData == undefined || this.xmlData.toString().length == 0)
{
   this.onEnterFrame = function()
   {
      if(this.xmlData != undefined && this.xmlData.toString().length > 0)
      {
         this.game_mc.setData(this.xmlData);
         delete this.onEnterFrame;
      }
   };
}
else
{
   this.game_mc.setData(this.xmlData);
}
