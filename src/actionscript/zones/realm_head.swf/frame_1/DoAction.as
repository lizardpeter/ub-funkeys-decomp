function clickOnObject() /*: 9 */
{
   if(!this.click_bln)
   {
      return;
   }
   var _loc2_ = this.zone_mc.grid_mc.getNodeAt({x: 40, y: 46});
   if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
   {
      this.startDistraction();
   }
   else if(this.zone_mc.grid_mc.isNodeFree(_loc2_))
   {
      this.bitty_mc.walkToNode(_loc2_);
      this.bitty_mc.addEvent({node: _loc2_, owner: this, method: "startDistraction", arg: null});
   }
}
function startDistraction() /*: 9 */
{
   this.click_bln = false;
   this.bitty_mc.addAction({name: "rotateTo", arg: "up"});
   this.zone_mc.henchmanStopHunting();
   _global.setTimeout(this.zone_mc.popupMng_mc, "openSmartPopup", 500, "realm_daruma", {owner_mc: this, fun: "stopDistraction", firstTime: this.IsFirstTime, openedEye: this.openedEye});
}
function stopDistraction(_openedEye) /*: 5 3 */
{
   this.openedEye = _openedEye == 0 ? this.openedEye : _openedEye;
   if(this.openedEye == 1)
   {
      this.leftEye_mc._visible = true;
   }
   else if(this.openedEye == 2)
   {
      this.rightEye_mc._visible = true;
   }
   this.bitty_mc.addAction({name: "rotateTo", arg: "stop"});
   this.zone_mc.henchmanContinueHunting();
   if(!this.IsFirstTime && (!this.leftEye_mc._visible || !this.rightEye_mc._visible))
   {
      this.click_bln = true;
   }
   else
   {
      this.IsFirstTime = !this.IsFirstTime;
      this.addTimer(600000);
   }
}
function addTimer(__num)
{
   this.timeout_num = setTimeout(this, "permitClick", __num);
}
function permitClick()
{
   clearTimeout(this.timeout_num);
   this.timeout_num = null;
   this.click_bln = true;
   if(this.IsFirstTime)
   {
      this.rightEye_mc._visible = false;
      this.leftEye_mc._visible = false;
   }
}
this.zone_mc = this._parent._parent;
this.bitty_mc = this.zone_mc.bitty_mc;
this.click_bln = true;
this.timeout_num = 0;
this.IsFirstTime = true;
this.rightEye_mc._visible = false;
this.leftEye_mc._visible = false;
this.openedEye = 0;
