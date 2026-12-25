on(release){
   var crd = {x:42,y:120};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd,"right_up");
}
