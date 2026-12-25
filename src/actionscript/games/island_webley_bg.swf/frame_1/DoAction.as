function stopIt()
{
   CLogger.trace(this + " >>>>  stopIt");
   for(var i = 1; i < 11; i++)
   {
      eval("spider" + i).stop();
   }
}
function playIt()
{
   CLogger.trace(this + " >>>>  playIt");
   for(var i = 1; i < 11; i++)
   {
      eval("spider" + i).play();
   }
}
