var arrUp = new Array();
var j = 0;
i = 1;
while(i < 11)
{
   if(_parent.arrFalling[i] == 0)
   {
      arrUp[j] = i;
      j++;
   }
   i++;
}
this.onEnterFrame = function()
{
   j = 0;
   while(j < arrUp.length)
   {
      eval("_parent." + arrUp[j])._y -= 5.5;
      j++;
   }
};
_parent.snd12.stop();
