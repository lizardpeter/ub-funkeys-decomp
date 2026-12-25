function initIt(Void) /*: 4 0 */
{
   _btn.addHint(zone_mc.message_cl.getMsgById("dist_realm_sidd0"));
   _btn.onRelease = function() /*: 4 */
   {
      this._parent.clickOnObject({x: 21, y: 21});
   };
}
function stopIt(Void)
{
   if(aniTimeout != null)
   {
      clearTimeout(aniTimeout);
   }
   this._mc.gotoAndStop(1);
}
function playIt(Void)
{
   clearTimeout(aniTimeout);
   var _loc2_ = 5 + Math.floor(Math.random() * 10);
   aniTimeout = setTimeout(this, "playAnimation", _loc2_ * 1000);
}
function playAnimation(Void)
{
   clearTimeout(aniTimeout);
   if(this._mc._currentframe == 1)
   {
      this._mc.gotoAndPlay("meditation");
   }
}
function clickOnObject(__node) /*: 8 3 */
{
   if(__node.x == this.bitty_mc.node.x && __node.y == this.bitty_mc.node.y)
   {
      playDistraction();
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
function playDistraction(Void)
{
   root.QuestMng.checkEvents("checkitem", "482a");
   if(zone_mc.user_cls.findMilestone("51") == null)
   {
      zone_mc.popupMng_mc.openMilestonePopup("51", null, zone_mc, "awardItem", "436a", null, 0.05);
      zone_mc.user_cls.completeGame("4");
      return;
   }
   if(kingData != null)
   {
      showBotChat(kingData.aBotChat[Math.floor(Math.random() * kingData.aBotChat.length)].phrase);
   }
}
function showBotChat(msg) /*: 6 3 */
{
   CLogger.trace("KingSidd::showBotChat: " + msg);
   if(bubble_mc != null)
   {
      return;
   }
   var _loc2_ = {x: 60, y: 100};
   this.localToGlobal(_loc2_);
   zone_mc.globalToLocal(_loc2_);
   bubble_mc = new CChatBubble(msg, this, _loc2_);
}
var root = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT"));
var zone_mc = this._parent._parent;
var bitty_mc = this.zone_mc.bitty_mc;
var owner = zone_mc;
var bubble_mc;
var kingData = zone_mc._DataMng.getFunkeyData("40000111");
var aniTimeout;
