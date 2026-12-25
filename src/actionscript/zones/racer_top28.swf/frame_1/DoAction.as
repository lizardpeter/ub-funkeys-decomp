function stopIt()
{
   bStop = true;
}
function playIt()
{
   bStop = false;
   for(var i = 1; i < 5; i++)
   {
      eval("mcFlag" + i).play();
   }
}
var bStop = true;
stopIt();
