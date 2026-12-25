on(release){
   var crd = {x:262,y:221};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd,"left_up");
}
