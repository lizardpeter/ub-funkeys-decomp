on(release){
   var crd = {x:327,y:183};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd,"stop");
}
