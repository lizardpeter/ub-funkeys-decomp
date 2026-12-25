class org.as2lib.data.holder.array.ArrayIterator extends org.as2lib.core.BasicClass implements org.as2lib.data.holder.Iterator
{
   var index;
   var target;
   function ArrayIterator(newTarget)
   {
      super();
      this.target = newTarget;
      this.index = -1;
   }
   function hasNext(Void)
   {
      return this.index < this.target.length - 1;
   }
   function next(Void)
   {
      if(!this.hasNext())
      {
         throw new org.as2lib.data.holder.NoSuchElementException("There is no more element.",this,arguments);
      }
      return this.target[++this.index];
   }
   function remove(Void)
   {
      if(this.index < 0)
      {
         throw new org.as2lib.env.except.IllegalStateException("You tried to remove an element before calling the #next() method. Thus there is no element selected to remove.",this,arguments);
      }
      this.target.splice(this.index--,1);
   }
}
