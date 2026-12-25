function initIt(Void) /*: 4 0 */
{
   _btn.addHint(zone_mc.message_cl.getMsgById("hall_ssl"));
   _btn.onRelease = function() /*: 4 */
   {
      this._parent.clickOnObject({x: 31, y: 106});
   };
}
function clickOnObject(__node) /*: 12 3 */
{
   if(__node.x == bitty_mc.node.x && __node.y == bitty_mc.node.y)
   {
      zone_mc.root.screenMng_mc.openNewScreen("hall", {id: this._parent.kind, zoneid: zone_mc.sId, jammer: null, familiar: null});
      zone_mc.removeHenchman();
   }
   else
   {
      _loc2_ = zone_mc.grid_mc.getNodeAt(__node);
      if(zone_mc.grid_mc.isNodeFree(_loc2_))
      {
         bitty_mc.walkToNode(_loc2_);
         bitty_mc.addEvent({node: _loc2_, owner: this, method: "clickOnObject", arg: [__node]});
      }
   }
}
var zone_mc = this._parent._parent;
var bitty_mc = this.zone_mc.bitty_mc;
