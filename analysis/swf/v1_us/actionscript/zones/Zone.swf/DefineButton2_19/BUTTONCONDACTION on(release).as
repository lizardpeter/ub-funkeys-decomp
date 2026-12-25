on(release){
   var crd = {x:this._xmouse,y:this._ymouse};
   var n = this.zone_mc.grid_mc.getNodeAtCrd(crd);
   if(this.zone_mc.grid_mc.getNodeAt(n).path == true)
   {
      CLogger.trace("this.zone_mc.bitty_mc.walkToNode " + n.x + " " + n.y);
      this.zone_mc.bitty_mc.clearEvents();
      this.zone_mc.bitty_mc.walkToNode(n);
   }
}
