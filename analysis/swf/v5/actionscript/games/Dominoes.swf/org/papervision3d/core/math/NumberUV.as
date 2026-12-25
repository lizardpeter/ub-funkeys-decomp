package org.papervision3d.core.math
{
   public class NumberUV
   {
      
      public var u:Number;
      
      public var v:Number;
      
      public function NumberUV(u:Number = 0, v:Number = 0)
      {
         super();
         this.u = u;
         this.v = v;
      }
      
      public static function get ZERO() : NumberUV
      {
         return new NumberUV(0,0);
      }
      
      public static function median(a:NumberUV, b:NumberUV) : NumberUV
      {
         if(a == null)
         {
            return null;
         }
         if(b == null)
         {
            return null;
         }
         return new NumberUV((a.u + b.u) / 2,(a.v + b.v) / 2);
      }
      
      public static function weighted(a:NumberUV, b:NumberUV, aw:Number, bw:Number) : NumberUV
      {
         if(a == null)
         {
            return null;
         }
         if(b == null)
         {
            return null;
         }
         var d:Number = aw + bw;
         var ak:Number = aw / d;
         var bk:Number = bw / d;
         return new NumberUV(a.u * ak + b.u * bk,a.v * ak + b.v * bk);
      }
      
      public function toString() : String
      {
         return "u:" + u + " v:" + v;
      }
      
      public function clone() : NumberUV
      {
         return new NumberUV(this.u,this.v);
      }
   }
}

