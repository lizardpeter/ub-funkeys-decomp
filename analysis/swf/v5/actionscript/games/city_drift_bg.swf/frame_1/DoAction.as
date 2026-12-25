function playIt()
{
   this.l_mc.play();
   var _loc2_ = 0;
   while(_loc2_ < 10)
   {
      this["f_" + _loc2_.toString() + "_mc"].play();
      _loc2_ = _loc2_ + 1;
   }
}
function stopIt()
{
   this.l_mc.stop();
   var _loc2_ = 0;
   while(_loc2_ < 10)
   {
      this["f_" + _loc2_.toString() + "_mc"].stop();
      _loc2_ = _loc2_ + 1;
   }
}
