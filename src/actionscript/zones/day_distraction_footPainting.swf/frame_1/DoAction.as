function initIt() /*: 8 */
{
   green_mc.busy = new Array({x: 96, y: 126}, {x: 96, y: 125}, {x: 96, y: 124}, {x: 95, y: 125}, {x: 95, y: 124});
   green_mc.nColor = 12189440;
   blue_mc.busy = new Array({x: 96, y: 130}, {x: 96, y: 129}, {x: 95, y: 130}, {x: 95, y: 129}, {x: 95, y: 128});
   blue_mc.nColor = 14376959;
   yellow_mc.busy = new Array({x: 91, y: 135}, {x: 90, y: 135}, {x: 91, y: 134}, {x: 90, y: 134});
   yellow_mc.nColor = 15595085;
   orange_mc.busy = new Array({x: 92, y: 132}, {x: 93, y: 133}, {x: 94, y: 133}, {x: 93, y: 134}, {x: 94, y: 134});
   orange_mc.nColor = 16745728;
   var _loc5_ = grid_mc.getNodeAtCrd({x: _parent._x + 160, y: _parent._y + 25});
   for(var _loc3_ = 0; _loc3_ < movie_arr.length; _loc3_++)
   {
      _loc4_ = movie_arr[_loc3_].busy;
      for(_loc2_ = 0; _loc2_ < _loc4_.length; _loc2_++)
      {
         addEvent(movie_arr[_loc3_], _loc4_[_loc2_]);
      }
   }
}
function onHasCome(__mc, __node)
{
   __mc.play();
   setTimeout(this, "addEvent", 100, __mc, __node);
   clearInterval(this.paintInt);
   this.paintInt = setInterval(this, "stopDraw", 10000);
   bitty_mc.setFootPrintsColor(__mc.nColor);
}
function stopDraw(Void)
{
   clearInterval(this.paintInt);
   if(bitty_mc.nDirtLevel == 0 || bitty_mc.data.special != "0")
   {
      bitty_mc.setFootPrintsColor(null);
   }
   else
   {
      bitty_mc.setFootPrintsColor(defColor);
   }
}
function addEvent(__mc, __node) /*: 7 6 3 */
{
   owner.addEventForNode({node: __node, owner: this, method: "onHasCome", arg: [__mc, __node]});
}
function getBusy(n_x, n_y) /*: 7 6 5 */
{
   var _loc2_ = grid_mc.getNodeAtCrd({x: _parent._x, y: _parent._y});
   _loc2_.x += n_x;
   _loc2_.y += n_y;
   return _loc2_;
}
var owner = this._parent._parent;
var grid_mc = owner.grid_mc;
var bitty_mc = owner.bitty_mc;
var movie_arr = new Array(green_mc, blue_mc, yellow_mc, orange_mc);
var paintInt;
var defColor = 10053171;
