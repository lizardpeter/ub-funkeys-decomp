function stopIt()
{
   bStop = true;
}
function playIt()
{
   bStop = false;
   var i = 1;
   while(i < 5)
   {
      eval("mcFlag" + i).play();
      i++;
   }
}
var bStop = true;
stopIt();
