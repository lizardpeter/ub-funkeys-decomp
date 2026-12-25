function stopIt()
{
   var _loc2_ = 1;
   while(_loc2_ < 5)
   {
      this["car" + _loc2_ + "_mc"].stop();
      this["player" + _loc2_ + "_mc"].stop();
      _loc2_ = _loc2_ + 1;
   }
}
function playIt()
{
   var _loc2_ = 1;
   while(_loc2_ < 5)
   {
      this["car" + _loc2_ + "_mc"].play();
      this["player" + _loc2_ + "_mc"].play();
      _loc2_ = _loc2_ + 1;
   }
}
stop();
