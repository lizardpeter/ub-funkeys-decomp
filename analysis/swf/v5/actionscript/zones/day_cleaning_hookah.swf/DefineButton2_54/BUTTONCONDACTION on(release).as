on(release){
   var crd = {x:47,y:293};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd,"stop");
}
