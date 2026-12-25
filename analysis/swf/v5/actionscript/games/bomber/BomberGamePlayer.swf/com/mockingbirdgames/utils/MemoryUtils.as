package com.mockingbirdgames.utils
{
   import flash.net.LocalConnection;
   
   public class MemoryUtils
   {
      
      public function MemoryUtils()
      {
         super();
      }
      
      public static function forceGarbageCollection() : void
      {
         try
         {
            new LocalConnection().connect("force_gc");
            new LocalConnection().connect("force_gc");
         }
         catch(e:*)
         {
         }
      }
   }
}

