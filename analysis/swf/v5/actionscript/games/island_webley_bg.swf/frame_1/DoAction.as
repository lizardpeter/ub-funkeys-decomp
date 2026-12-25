function stopIt()
{
   CLogger.trace(this + " >>>>  stopIt");
   var i = 1;
   while(i < 11)
   {
      eval("spider" + i).stop();
      i++;
   }
}
function playIt()
{
   CLogger.trace(this + " >>>>  playIt");
   var i = 1;
   while(i < 11)
   {
      eval("spider" + i).play();
      i++;
   }
}
