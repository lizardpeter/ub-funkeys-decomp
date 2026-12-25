function playIt()
{
   for(var _loc2_ = 0; _loc2_ < 6; _loc2_++)
   {
      this["m_" + _loc2_.toString() + "_mc"].gotoAndPlay(1);
   }
}
function stopIt()
{
   for(var _loc2_ = 0; _loc2_ < 6; _loc2_++)
   {
      this["m_" + _loc2_.toString() + "_mc"].gotoAndStop(1);
   }
}
