this.onEnterFrame = function()
{
   for(j = 0; j < arrUp.length; j++)
   {
      eval("_parent." + arrUp[j])._y += 5.5;
   }
};
_parent.snd12.stop();
