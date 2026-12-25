stop();
CLogger.trace("FISHING >> RESULT  " + prize);
if(prize != null)
{
   this.container_mc._x = 280;
   this.container_mc._y = 180;
   this.msg_txt.text = "CONGRATULATIONS! YOU CAUGHT A " + prize.name + "!";
   CLogger.trace("FISHING >> text  " + this.msg_txt.text);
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
