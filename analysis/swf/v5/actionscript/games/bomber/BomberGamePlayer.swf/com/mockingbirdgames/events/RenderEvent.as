package com.mockingbirdgames.events
{
   import flash.display.BitmapData;
   import flash.events.Event;
   
   public class RenderEvent extends Event
   {
      
      public static const PRE_RENDER:String = "preRender";
      
      public static const RENDER:String = "render";
      
      public static const POST_RENDER:String = "postRender";
      
      public var deltaTime:Number;
      
      public var renderTarget:BitmapData;
      
      public function RenderEvent(param1:String, param2:BitmapData, param3:Number = 0)
      {
         super(param1);
         this.renderTarget = param2;
         this.deltaTime = param3;
      }
      
      override public function toString() : String
      {
         return formatToString("RenderEvent","type","renderTarget","deltaTime");
      }
      
      override public function clone() : Event
      {
         return new RenderEvent(type,renderTarget,deltaTime);
      }
   }
}

