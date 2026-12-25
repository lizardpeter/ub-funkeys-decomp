function initIt(Void) /*: 4 0 */
{
   _btn.addHint(zone_mc.message_cl.getMsgById("leave_room", [zone_mc.message_cl.getMsgById("zn_city")]));
   _btn.onRelease = function() /*: 4 */
   {
      this._parent.clickOnObject({x: 71, y: 40});
   };
}
function clickOnObject(__node) /*: 8 3 */
{
   if(__node.x == this.bitty_mc.node.x && __node.y == this.bitty_mc.node.y)
   {
      zone_mc.leaveRoom();
   }
   else
   {
      _loc2_ = this.zone_mc.grid_mc.getNodeAt(__node);
      if(this.zone_mc.grid_mc.isNodeFree(_loc2_))
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node: _loc2_, owner: this, method: "clickOnObject", arg: [__node]});
      }
   }
}
var zone_mc = this._parent._parent;
var bitty_mc = this.zone_mc.bitty_mc;
