package org.papervision3d.objects.special
{
   import org.papervision3d.core.geom.renderables.Vertex3D;
   import org.papervision3d.objects.special.commands.BeginFill;
   import org.papervision3d.objects.special.commands.CurveTo;
   import org.papervision3d.objects.special.commands.EndFill;
   import org.papervision3d.objects.special.commands.LineStyle;
   import org.papervision3d.objects.special.commands.LineTo;
   import org.papervision3d.objects.special.commands.MoveTo;
   
   public class Graphics3D
   {
      
      private var vectorshape:VectorShape3D;
      
      public function Graphics3D(vectorshape:VectorShape3D)
      {
         super();
         this.vectorshape = vectorshape;
      }
      
      public function endFill() : void
      {
         vectorshape.graphicsCommands.push(new EndFill());
      }
      
      public function drawRect(x:Number, y:Number, width:Number, height:Number) : void
      {
         moveTo(x,y);
         lineTo(x + width,y);
         lineTo(x + width,y + height);
         lineTo(x,y + height);
         lineTo(x,y);
      }
      
      public function curveTo(controlX:Number, controlY:Number, anchorX:Number, anchorY:Number) : void
      {
         var v:Vertex3D = new Vertex3D(controlX,controlY,0);
         vectorshape.geometry.vertices.push(v);
         var vc:Vertex3D = new Vertex3D(anchorX,anchorY,0);
         vectorshape.geometry.vertices.push(vc);
         vectorshape.graphicsCommands.push(new CurveTo(v,vc));
      }
      
      public function moveTo(x:Number, y:Number) : void
      {
         var v:Vertex3D = new Vertex3D(x,y,0);
         vectorshape.geometry.vertices.push(v);
         vectorshape.graphicsCommands.push(new MoveTo(v));
      }
      
      public function clear() : void
      {
         vectorshape.geometry.vertices = [];
         vectorshape.geometry.faces = [];
         vectorshape.graphicsCommands = [];
      }
      
      public function drawRoundRect(x:Number, y:Number, width:Number, height:Number, ellipseWidth:Number, ellipseHeight:Number) : void
      {
         moveTo(x,y + ellipseHeight);
         curveTo(x,y,x + ellipseWidth,y);
         lineTo(x + width - ellipseWidth,y);
         curveTo(x + width,y,x + width,y + ellipseHeight);
         lineTo(x + width,y + height - ellipseHeight);
         curveTo(x + width,y + height,x + width - ellipseHeight,y + height);
         lineTo(x + ellipseWidth,y + height);
         curveTo(x,y + height,x,y + height - ellipseHeight);
         lineTo(x,y + ellipseHeight);
      }
      
      public function lineTo(x:Number, y:Number) : void
      {
         var v:Vertex3D = new Vertex3D(x,y,0);
         vectorshape.geometry.vertices.push(v);
         vectorshape.graphicsCommands.push(new LineTo(v));
      }
      
      public function drawCircle(x:Number, y:Number, radius:Number, numPoints:int = 8) : void
      {
         drawEllipse(x,y,radius,radius,numPoints);
      }
      
      public function drawEllipse(x:Number, y:Number, width:Number, height:Number, numPoints:int = 8) : void
      {
         var xc:Number = NaN;
         var yc:Number = NaN;
         var points:Array = new Array();
         var step:Number = 2 * Math.PI / numPoints;
         for(var i:int = 0; i < numPoints; i++)
         {
            points[i] = new Object();
            points[i].x = x + Math.sin(i * step) * width;
            points[i].y = y + Math.cos(i * step) * height;
         }
         var xc1:Number = (points[0].x + points[numPoints - 1].x) / 2;
         var yc1:Number = (points[0].y + points[numPoints - 1].y) / 2;
         moveTo(xc1,yc1);
         for(i = 0; i < numPoints - 1; i++)
         {
            xc = (points[i].x + points[i + 1].x) / 2;
            yc = (points[i].y + points[i + 1].y) / 2;
            curveTo(points[i].x,points[i].y,xc,yc);
         }
         curveTo(points[i].x,points[i].y,xc1,yc1);
      }
      
      public function beginFill(color:uint, alpha:Number = 1) : void
      {
         vectorshape.graphicsCommands.push(new BeginFill(color,alpha));
      }
      
      public function lineStyle(thickness:Number = -1, color:uint = 0, alpha:Number = 1, pixelHinting:Boolean = false, scaleMode:String = "normal", caps:String = null, joints:String = null, miterLimit:Number = 3) : void
      {
         vectorshape.graphicsCommands.push(new LineStyle(thickness,color,alpha,pixelHinting,scaleMode,caps,joints,miterLimit));
      }
   }
}

