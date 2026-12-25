this.onEnterFrame = function()
{
   j = 0;
   while(j < arrUp.length)
   {
      eval("_parent." + arrUp[j])._y += 5.5;
      j++;
   }
};
_parent.snd12.stop();
