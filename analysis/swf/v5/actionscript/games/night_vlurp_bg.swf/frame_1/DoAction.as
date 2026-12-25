function playIt()
{
   this.m_mc.gotoAndPlay(1);
   var _loc2_ = 0;
   while(_loc2_ < 11)
   {
      this["l_" + _loc2_.toString() + "_mc"].play();
      _loc2_ = _loc2_ + 1;
   }
}
function stopIt()
{
   this.m_mc.gotoAndStop(1);
   var _loc2_ = 0;
   while(_loc2_ < 11)
   {
      this["l_" + _loc2_.toString() + "_mc"].stop();
      _loc2_ = _loc2_ + 1;
   }
}
