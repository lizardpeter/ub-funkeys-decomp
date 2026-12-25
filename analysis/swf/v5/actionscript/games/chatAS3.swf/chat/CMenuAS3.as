package chat
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol11")]
   public class CMenuAS3 extends MovieClip
   {
      
      public var bg_mc:MovieClip;
      
      public var linesArr:Array;
      
      public var botLine_mc:MovieClip;
      
      public var topLine_mc:MovieClip;
      
      public function CMenuAS3()
      {
         super();
         linesArr = new Array();
      }
   }
}

