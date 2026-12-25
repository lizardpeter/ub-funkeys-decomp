on(release){
   var crd = {x:395,y:265};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd,"stop");
}
