var wx = false;
var wx2 = false;
i = 1;
while(i < 11)
{
   if(_parent.arrFalling[i] == 1 || _parent.arrFalling[i] == -1)
   {
      eval("_parent." + i).removeMovieClip();
      if(random(3) == 1)
      {
         _parent.loud(i,false,"knock1",14);
      }
      else if(random(2) == 1)
      {
         wx = true;
      }
      else
      {
         wx2 = true;
      }
   }
   i++;
}
_parent.snd12.stop();
