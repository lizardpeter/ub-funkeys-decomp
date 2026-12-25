on(release){
   CLogger.trace("CLICK");
   var crd = {x:540,y:234};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd,"left_up");
}
