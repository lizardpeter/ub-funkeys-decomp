class org.as2lib.data.holder.ProtectedIterator extends org.as2lib.core.BasicClass implements org.as2lib.data.holder.Iterator
{
   var iterator;
   function ProtectedIterator(iterator)
   {
      super();
      this.iterator = iterator;
   }
   function hasNext(Void)
   {
      return this.iterator.hasNext();
   }
   function next(Void)
   {
      return this.iterator.next();
   }
   function remove(Void)
   {
      throw new org.as2lib.env.except.UnsupportedOperationException("This Iterator does not support the remove() method.",this,arguments);
   }
}
