on(release){
   var crd = {x:-24,y:-5};
   localToGlobal(crd);
   this._parent.owner.clickOnObject(this._parent,crd);
}
