var arrUp = new Array();
var j = 0;
for(i = 1; i < 11; i++)
{
   if(_parent.arrFalling[i] == 0)
   {
      arrUp[j] = i;
      j++;
   }
}
this.onEnterFrame = function()
{
   for(j = 0; j < arrUp.length; j++)
   {
      eval("_parent." + arrUp[j])._y -= 5.5;
   }
};
_parent.snd12.stop();
