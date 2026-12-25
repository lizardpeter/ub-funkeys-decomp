function stopIt()
{
   for(var _loc2_ = 1; _loc2_ < 5; _loc2_++)
   {
      this["car" + _loc2_ + "_mc"].stop();
      this["player" + _loc2_ + "_mc"].stop();
   }
}
function playIt()
{
   for(var _loc2_ = 1; _loc2_ < 5; _loc2_++)
   {
      this["car" + _loc2_ + "_mc"].play();
      this["player" + _loc2_ + "_mc"].play();
   }
}
stop();
