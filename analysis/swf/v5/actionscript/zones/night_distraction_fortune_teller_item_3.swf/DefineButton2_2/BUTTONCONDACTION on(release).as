on(release){
   var crd = {x:60,y:60};
   localToGlobal(crd);
   this._parent.owner.clickOnObject(this._parent,crd);
}
