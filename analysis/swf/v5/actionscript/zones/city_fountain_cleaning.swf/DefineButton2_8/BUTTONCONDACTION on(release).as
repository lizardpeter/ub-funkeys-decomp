on(release){
   var crd = {x:124,y:77};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd,"stop");
}
