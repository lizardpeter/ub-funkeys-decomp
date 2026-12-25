on(release){
   var crd = {x:-35,y:150};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd);
}
