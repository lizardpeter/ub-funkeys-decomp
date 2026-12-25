on(release){
   var crd = {x:this._btn._x,y:this._btn._y};
   localToGlobal(crd);
   this._parent.clickOnHelp(crd);
}
