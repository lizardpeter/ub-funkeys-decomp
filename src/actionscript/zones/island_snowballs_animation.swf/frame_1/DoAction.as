function playIt()
{
   clearInterval(checkInt);
   checkInt = setInterval(checkBittyPos, 1000);
}
function stopIt()
{
   clearInterval(checkInt);
   checkInt = null;
}
function checkBittyPos()
{
   if(Math.abs(baseNode.x - bitty.node.x) < 6 && Math.abs(baseNode.y - bitty.node.y) < 6)
   {
      if(blnAllowPlay)
      {
         blnAllowPlay = false;
         mcSnowballs.gotoAndPlay(1);
      }
   }
}
function setAllow()
{
   blnAllowPlay = true;
}
var checkInt = null;
var blnAllowPlay = true;
var zone = this._parent._parent;
var grid = zone.grid_mc;
var bitty = zone.bitty_mc;
var crd = {x: 360, y: 322};
this.localToGlobal(crd);
var baseNode = grid.getNodeAtCrd(crd);
