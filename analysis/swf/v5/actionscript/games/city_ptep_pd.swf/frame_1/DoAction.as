function playIt()
{
   var _loc2_ = 0;
   while(_loc2_ < 4)
   {
      this["l_" + _loc2_.toString() + "_mc"].gotoAndPlay(1);
      _loc2_ = _loc2_ + 1;
   }
}
function stopIt()
{
   var _loc2_ = 0;
   while(_loc2_ < 4)
   {
      this["l_" + _loc2_.toString() + "_mc"].gotoAndStop(400);
      _loc2_ = _loc2_ + 1;
   }
}
