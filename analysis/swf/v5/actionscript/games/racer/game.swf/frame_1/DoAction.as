stop();
var loadPath = "games/racer/";
if((this == _root || _parent.blnWrapped) && _parent.blnActive != true)
{
   loadPath = "";
}
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() >= this.getBytesTotal())
   {
      this.gotoAndStop(2);
      delete this.onEnterFrame;
   }
};
