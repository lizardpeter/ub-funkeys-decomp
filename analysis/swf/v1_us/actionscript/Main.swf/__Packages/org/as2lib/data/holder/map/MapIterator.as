class org.as2lib.data.holder.map.MapIterator extends org.as2lib.core.BasicClass implements org.as2lib.data.holder.Iterator
{
   var iterator;
   var key;
   var target;
   function MapIterator(newTarget)
   {
      super();
      this.target = newTarget;
      this.iterator = new org.as2lib.data.holder.array.ArrayIterator(this.target.getKeys());
   }
   function hasNext(Void)
   {
      return this.iterator.hasNext();
   }
   function next(Void)
   {
      this.key = this.iterator.next();
      return this.target["get"](this.key);
   }
   function remove(Void)
   {
      this.iterator.remove();
      this.target.remove(this.key);
   }
}
