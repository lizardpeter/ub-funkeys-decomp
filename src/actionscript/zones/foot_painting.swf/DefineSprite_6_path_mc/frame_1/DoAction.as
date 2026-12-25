function removePath()
{
   if(time > 1)
   {
      this._alpha -= 1;
   }
   else
   {
      this.removeMovieClip();
   }
   time--;
}
var time = 100;
setInterval(this, "removePath", 7100);
