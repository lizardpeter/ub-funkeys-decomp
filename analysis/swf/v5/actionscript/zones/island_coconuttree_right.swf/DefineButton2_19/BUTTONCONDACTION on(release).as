on(release){
   if(_currentframe <= 2)
   {
      zone_mc.root.toolBar_mc.showMessage(zone_mc.message_cl.getMsgById("dis_coco_cl"));
   }
   var crd = {x:253,y:285};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd);
   if(!blnShaken)
   {
      if(pineappleOrd == shakeCnt && blnPineapple)
      {
         zone_mc.root.toolBar_mc.showMessage(zone_mc.message_cl.getMsgById("dis_coco_pa"));
      }
   }
}
