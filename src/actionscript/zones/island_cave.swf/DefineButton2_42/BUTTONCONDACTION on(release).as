on(release){
   var item_xml = zone_mc.user_cls.findItem("187a");
   if(item_xml != null)
   {
      zone_mc.root.toolBar_mc.showMessage(zone_mc.message_cl.getMsgById("key_ac_click_187a"));
   }
   blnUpDir = false;
   var crd = {x:253,y:349};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd,"left_up");
}
