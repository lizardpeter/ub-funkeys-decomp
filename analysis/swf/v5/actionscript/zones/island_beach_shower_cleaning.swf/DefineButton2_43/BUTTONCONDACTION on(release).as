on(release){
   var crd = {x:281,y:239};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd,"right_up");
}
