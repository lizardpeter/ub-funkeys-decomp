on(release){
   var crd = {x:246,y:424};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd);
}
