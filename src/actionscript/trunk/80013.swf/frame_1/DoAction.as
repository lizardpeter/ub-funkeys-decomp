function playIt(Void)
{
   _mc.play();
}
function stopIt(Void)
{
   _mc.stop();
}
function stopIt()
{
   this._mc.gotoAndStop(1);
   this._mc.shocked_mc.stop();
}
function playIt()
{
   this._mc.play();
   this._mc.shocked_mc.play();
}
