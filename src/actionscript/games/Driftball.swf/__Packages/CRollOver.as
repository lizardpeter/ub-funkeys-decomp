class CRollOver extends CComponent
{
   var _name;
   var _parent;
   var mcCheckArea;
   var blnOnLeaving = false;
   var blnCheck = true;
   var blnHitCheck = true;
   function CRollOver()
   {
      super();
      this._parent.arrComponents.push(this);
      this._parent.arrComponentTypes.push("RollOver");
      this._parent.arrRollOvers.push(this);
      this.mcCheckArea._visible = false;
   }
   function activate(obj)
   {
      if(this.blnOnLeaving)
      {
         this[obj._name] = true;
      }
      else
      {
         this._parent[this._name + "Over"](obj);
      }
   }
   function reset(obj)
   {
      if(this.blnOnLeaving)
      {
         if(this[obj._name])
         {
            this[obj._name] = false;
            this._parent[this._name + "Over"](obj);
         }
      }
   }
}
