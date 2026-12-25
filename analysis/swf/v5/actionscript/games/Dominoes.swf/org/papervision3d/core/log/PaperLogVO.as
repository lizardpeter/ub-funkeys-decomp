package org.papervision3d.core.log
{
   public class PaperLogVO
   {
      
      public var msg:String;
      
      public var level:int;
      
      public var arg:Array;
      
      public var object:Object;
      
      public function PaperLogVO(level:int, msg:String, object:Object, arg:Array)
      {
         super();
         this.level = level;
         this.msg = msg;
         this.object = object;
         this.arg = arg;
      }
   }
}

