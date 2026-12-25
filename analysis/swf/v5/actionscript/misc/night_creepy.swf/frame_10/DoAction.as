stop();
var _fmt = this.msg_txt.getTextFormat();
_fmt.font = "DefFont_b";
this.msg_txt.setTextFormat(_fmt);
this.msg_txt.setNewTextFormat(_fmt);
this.msg_txt.embedFonts = true;
if(prize != null)
{
   this.container_mc._x = 412;
   this.container_mc._y = 269;
   this.msg_txt.text = this._parent.message_cl.getMsgById("creepy_catch",[prize.name]);
   this.container_mc.loadMovie(PATH_ITEMS + prize.fill);
   CLogger.trace("FISHING PRIZE!!  " + (PATH_ITEMS + prize.fill));
   this.onEnterFrame = function()
   {
      if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0)
      {
         this.container_mc.gotoAndStop(prize.frame);
         CLogger.trace("FISHING PRIZE!! prize.frame= " + prize.frame);
         this.container_mc._x -= Math.round(this.container_mc._width / 2);
         this.container_mc._y -= Math.round(this.container_mc._height / 2);
         delete this.onEnterFrame;
      }
   };
}
else
{
   this.msg_txt.text = "CONGRATULATIONS! YOU CAUGHT THE #" + prizeId + ".\nSORRY, IT\'S NOT FOUND IN THE DATABASE...";
}
