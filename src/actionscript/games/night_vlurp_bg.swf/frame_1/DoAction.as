function playIt()
{
   this.m_mc.gotoAndPlay(1);
   for(var _loc2_ = 0; _loc2_ < 11; _loc2_++)
   {
      this["l_" + _loc2_.toString() + "_mc"].play();
   }
}
function stopIt()
{
   this.m_mc.gotoAndStop(1);
   for(var _loc2_ = 0; _loc2_ < 11; _loc2_++)
   {
      this["l_" + _loc2_.toString() + "_mc"].stop();
   }
}
