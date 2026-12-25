on(release){
   var crd = {x:247,y:321};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd,"left_up");
}
