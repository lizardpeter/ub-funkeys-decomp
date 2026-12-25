function stopIt()
{
   bStop = true;
}
function playIt()
{
   bStop = false;
   for(var i = 1; i < 4; i++)
   {
      eval("mcFlag" + i).play();
   }
}
var bStop = true;
stopIt();
