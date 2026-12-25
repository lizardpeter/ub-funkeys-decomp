on(release){
   var crd = {x:this._xmouse,y:this._ymouse};
   var n = this.grid_mc.getNodeAtCrd(crd);
   if(this.grid_mc.isNodeFree(n) == true)
   {
      this.onGridClick();
      this.bitty_mc.walkToNode(n);
   }
}
