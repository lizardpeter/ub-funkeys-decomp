on(release){
   var crd = {x:this._xmouse,y:this._ymouse};
   var n = this.station_mc.grid_mc.getNodeAtCrd(crd);
   if(this.station_mc.grid_mc.isNodeFree(n) == true)
   {
      this.station_mc.bitty_mc.walkToNode(n);
   }
}
