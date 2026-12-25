package com.mockingbirdgames.funkeysapp.model.vo
{
   public class FunkeyDetailsVO
   {
      
      public var familiarId:String;
      
      public var funkeyId:String;
      
      public var jammerId:String;
      
      public function FunkeyDetailsVO(param1:String = "", param2:String = "", param3:String = "")
      {
         super();
         this.funkeyId = param1;
         this.familiarId = param2;
         this.jammerId = param3;
      }
   }
}

