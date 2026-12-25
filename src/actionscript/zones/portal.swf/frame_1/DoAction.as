function getPortalCrd(Void) /*: 5 0 */
{
   var _loc2_ = {x: this.door_btn._x, y: this.door_btn._y};
   localToGlobal(_loc2_);
   return _loc2_;
}
function initIt()
{
   this._btn.addHint(zone_mc.message_cl.getMsgById("portal", [zone_mc.message_cl.getMsgById("portal_br")]));
}
function stopIt()
{
}
function playIt()
{
}
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
this.door1_btn.useHandCursor = false;
