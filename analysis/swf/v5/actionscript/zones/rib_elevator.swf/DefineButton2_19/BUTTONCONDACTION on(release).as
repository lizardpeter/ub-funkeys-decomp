on(release){
   this.target_str = "playBottom";
   var crd = {x:120,y:700};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd);
   this.setTmpFocus();
}
