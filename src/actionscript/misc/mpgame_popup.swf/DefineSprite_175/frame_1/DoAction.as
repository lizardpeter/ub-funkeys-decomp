function onEnabled(prop, oldVal, newVal)
{
   if(oldVal != newVal)
   {
      owner._parent._parent.setLabelForMe(owner._parent, owner._txt, "up", newVal);
   }
   return newVal;
}
this._parent._parent.setLabelForMe(this._parent, this._txt, "up");
owner = this;
this._parent.watch("enabled", onEnabled);
