package com.mockingbirdgames.funkeysapp.model.vo
{
   public class LoadedGameVO
   {
      
      public static const MAKE:int = 0;
      
      public static const PLAY:int = 1;
      
      public var mode:int;
      
      public var xml:XML;
      
      public function LoadedGameVO(param1:int, param2:XML)
      {
         super();
         this.mode = param1;
         this.xml = param2;
      }
   }
}

