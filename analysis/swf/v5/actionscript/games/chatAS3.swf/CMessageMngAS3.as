package
{
   public class CMessageMngAS3
   {
      
      private var messageArr:Array;
      
      private var mainAS3:MainAS3;
      
      private var objArr:Array;
      
      public function CMessageMngAS3(param1:MainAS3)
      {
         super();
         mainAS3 = param1;
         init();
      }
      
      public function getMessageById(param1:String, param2:* = null) : void
      {
         if(messageArr[param1])
         {
            param2.text = messageArr[param1];
            return;
         }
         var _loc3_:int = -1;
         if(param2)
         {
            objArr.push(param2);
            _loc3_ = objArr.length - 1;
         }
         mainAS3.Comm.getMessage(_loc3_,param1);
      }
      
      public function setMessage(param1:XML) : void
      {
         var _loc2_:Number = Number(param1.@cnt);
         var _loc3_:String = param1.@mess;
         var _loc4_:String = param1.@messid;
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

