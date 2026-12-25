function smashegg()
{
   this["egg" + i].play();
}
var egg;
var i = 0;
myBreak.onRelease = function()
{
   smashegg();
   i++;
   if(i == 7)
   {
      this._parent._parent.area = null;
   }
};
