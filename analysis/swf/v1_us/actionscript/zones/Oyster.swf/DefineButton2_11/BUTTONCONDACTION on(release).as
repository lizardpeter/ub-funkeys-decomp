on(release){
   var crd = {x:290,y:290};
   this._parent.localToGlobal(crd);
   this._parent.mode = "lever";
   this._parent._parent._parent.clickOnObject(this._parent._parent,crd);
}
