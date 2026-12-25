function initIt(Void)
{
   numLaterns = 6;
   var _loc2_ = 1;
   while(_loc2_ < numLaterns)
   {
      flagPlay_arr[_loc2_] = 0;
      flagOff_arr[_loc2_] = 1;
      _loc2_ = _loc2_ + 1;
   }
   _loc2_ = 1;
   while(_loc2_ < 6)
   {
      this["_btn" + _loc2_].addHint(this.zone_mc.message_cl.getMsgById("dis_lanterns_over"));
      _loc2_ = _loc2_ + 1;
   }
}
function stopIt(Void)
{
}
function playIt(Void)
{
}
function clickOnObject(__node, __num)
{
   var _loc1_ = grid_mc.getCrdDistance(bitty_mc.node,__node);
   if(_loc1_.dx < 3 && _loc1_.dy < 3)
   {
      playDistraction(__num);
   }
}
function playDistraction(__num)
{
   CLogger.trace("Lanterns::playDistraction: ");
   if(flagOff_arr[__num])
   {
      if(!flagPlay_arr[__num])
      {
         beginTurnOn(__num);
         flagPlay_arr[__num] = 1;
      }
   }
   else if(!flagPlay_arr[__num])
   {
      beginTurnOff(__num);
      flagPlay_arr[__num] = 1;
   }
}
function beginTurnOn(__num)
{
   this.lanternsOn_mc["lantern" + __num].gotoAndPlay("begin turn on");
}
function beginTurnOff(__num)
{
   this.lanternsOn_mc["lantern" + __num].gotoAndPlay("begin turn off");
}
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var grid_mc = zone_mc.grid_mc;
var flagPlay_arr = new Array();
var flagOff_arr = new Array();
var numLaterns;
