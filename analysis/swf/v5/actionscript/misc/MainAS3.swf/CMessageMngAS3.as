package
{
   public class CMessageMngAS3
   {
      
      private var mainAS3:MainAS3;
      
      private var objArr:Array;
      
      private var messageArr:Array;
      
      public function CMessageMngAS3(param1:MainAS3)
      {
         super();
         mainAS3 = param1;
         init();
      }
      
      public function getMessageById(param1:String, param2:* = null) : void
      {
         var _loc3_:int = 0;
         if(messageArr[param1])
         {
            param2.text = messageArr[param1];
            return;
         }
         _loc3_ = -1;
         if(param2)
         {
            objArr.push(param2);
            _loc3_ = objArr.length - 1;
         }
         mainAS3.Comm.getMessage(_loc3_,param1);
      }
      
      public function setMessage(param1:XML) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:String = null;
         var _loc4_:String = null;
         _loc2_ = Number(param1.@cnt);
         _loc3_ = param1.@mess;
         _loc4_ = param1.@messid;
         messageArr[_loc4_] = _loc3_.toUpperCase();
         if(_loc2_ == -1)
         {
            return;
         }
         objArr[_loc2_].text = _loc3_.toUpperCase();
      }
      
      private function init() : void
      {
         messageArr = new Array();
         objArr = new Array();
      }
   }
}

