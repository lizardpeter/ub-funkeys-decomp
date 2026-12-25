class org.as2lib.data.holder.stack.SimpleStack extends org.as2lib.core.BasicClass implements org.as2lib.data.holder.Stack
{
   var values;
   function SimpleStack(Void)
   {
      super();
      this.values = new Array();
   }
   function push(value)
   {
      this.values.push(value);
   }
   function pop(Void)
   {
      if(this.isEmpty())
      {
         throw new org.as2lib.data.holder.EmptyDataHolderException("You tried to pop an element from an empty Stack.",this,arguments);
      }
      return this.values.pop();
   }
   function peek(Void)
   {
      if(this.isEmpty())
      {
         throw new org.as2lib.data.holder.EmptyDataHolderException("You tried to peek an element from an empty Stack.",this,arguments);
      }
      return this.values[this.values.length - 1];
   }
   function iterator(Void)
   {
      var _loc2_ = this.values.slice();
      _loc2_.reverse();
      return new org.as2lib.data.holder.ProtectedIterator(new org.as2lib.data.holder.array.ArrayIterator(_loc2_));
   }
   function isEmpty(Void)
   {
      return this.values.length < 1;
   }
   function toArray(Void)
   {
      var _loc2_ = this.values.concat();
      _loc2_.reverse();
      return _loc2_;
   }
   function toString(Void)
   {
      return org.as2lib.data.holder.HolderConfig.getStackStringifier().execute(this);
   }
}
