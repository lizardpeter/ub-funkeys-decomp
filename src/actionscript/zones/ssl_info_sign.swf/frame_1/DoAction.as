function initIt(Void) /*: 4 0 */
{
   _btn.addHint(zone_mc.message_cl.getMsgById("ssl_helpdesk_over"));
   _btn.onRelease = function() /*: 4 */
   {
      this._parent.clickOnObject({x: 32, y: 40});
   };
}
function clickOnObject(__node)
{
   zone_mc.popupMng_mc.openSmartPopup("trunk_help", null);
}
function playIt()
{
   this.mc_anim.gotoAndStop(1);
   if(zone_mc.user_cls.findMilestone("54") == null)
   {
      zone_mc.popupMng_mc.openMilestonePopup("54");
      zone_mc.root.toolBar_mc.showTrunk();
   }
}
function stopIt()
{
   this.mc_anim.gotoAndStop(2);
}
var zone_mc = this._parent._parent;
var bitty_mc = this.zone_mc.bitty_mc;
stopIt();
