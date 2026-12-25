on(release){
   var crd = {x:this._xmouse,y:this._ymouse};
   var n = this.gameroom_mc.grid_mc.getNodeAtCrd(crd);
   if(this.gameroom_mc.grid_mc.isNodeFree(n) == true)
   {
      this.gameroom_mc.openSlide(false);
      this.gameroom_mc.bitty_mc.walkToNode(n);
   }
}
