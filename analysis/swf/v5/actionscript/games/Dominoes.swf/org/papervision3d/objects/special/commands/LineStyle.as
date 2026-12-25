package org.papervision3d.objects.special.commands
{
   import flash.display.Graphics;
   
   public class LineStyle implements IVectorShape
   {
      
      public var caps:String;
      
      public var color:uint;
      
      public var joints:String;
      
      public var scaleMode:String;
      
      public var thickness:Number;
      
      public var pixelHinting:Boolean;
      
      public var miterLimit:Number;
      
      public var alpha:Number;
      
      public function LineStyle(thickness:Number = -1, color:uint = 0, alpha:Number = 1, pixelHinting:Boolean = false, scaleMode:String = "normal", caps:String = null, joints:String = null, miterLimit:Number = 3)
      {
         super();
         this.thickness = thickness;
         this.color = color;
         this.alpha = alpha;
         this.pixelHinting = pixelHinting;
         this.scaleMode = scaleMode;
         this.caps = caps;
         this.joints = joints;
         this.miterLimit = miterLimit;
      }
      
      public function draw(graphics:Graphics, prevDrawn:Boolean) : Boolean
      {
         if(thickness == -1)
         {
            graphics.lineStyle();
         }
         else
         {
            graphics.lineStyle(thickness,color,alpha,pixelHinting,scaleMode,caps,joints,miterLimit);
         }
         return prevDrawn;
      }
   }
}

