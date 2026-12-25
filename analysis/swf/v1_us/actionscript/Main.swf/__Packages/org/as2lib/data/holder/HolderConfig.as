class org.as2lib.data.holder.HolderConfig extends org.as2lib.core.BasicClass
{
   static var listStringifier;
   static var mapStringifier;
   static var queueStringifier;
   static var stackStringifier;
   function HolderConfig(Void)
   {
      super();
   }
   static function setMapStringifier(newStringifier)
   {
      mapStringifier = newStringifier;
   }
   static function getMapStringifier(Void)
   {
      if(!mapStringifier)
      {
         mapStringifier = new org.as2lib.data.holder.map.MapStringifier();
      }
      return mapStringifier;
   }
   static function setStackStringifier(newStringifier)
   {
      stackStringifier = newStringifier;
   }
   static function getStackStringifier(Void)
   {
      if(!stackStringifier)
      {
         stackStringifier = new org.as2lib.data.holder.stack.StackStringifier();
      }
      return stackStringifier;
   }
   static function setQueueStringifier(newStringifier)
   {
      queueStringifier = newStringifier;
   }
   static function getQueueStringifier(Void)
   {
      if(!queueStringifier)
      {
         queueStringifier = new org.as2lib.data.holder.queue.QueueStringifier();
      }
      return queueStringifier;
   }
   static function getListStringifier(Void)
   {
      if(!listStringifier)
      {
         listStringifier = new org.as2lib.data.holder.list.ListStringifier();
      }
      return listStringifier;
   }
}
