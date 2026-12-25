function playIt()
{
   this.l_mc.play();
   for(var _loc2_ = 0; _loc2_ < 10; _loc2_++)
   {
      this["f_" + _loc2_.toString() + "_mc"].play();
   }
}
function stopIt()
{
   this.l_mc.stop();
   for(var _loc2_ = 0; _loc2_ < 10; _loc2_++)
   {
      this["f_" + _loc2_.toString() + "_mc"].stop();
   }
}
