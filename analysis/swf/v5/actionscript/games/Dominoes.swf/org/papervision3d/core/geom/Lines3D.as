package org.papervision3d.core.geom
{
   import org.papervision3d.core.geom.renderables.Line3D;
   import org.papervision3d.core.geom.renderables.Vertex3D;
   import org.papervision3d.core.log.PaperLogger;
   import org.papervision3d.core.render.command.RenderLine;
   import org.papervision3d.core.render.data.RenderSessionData;
   import org.papervision3d.core.render.draw.ILineDrawer;
   import org.papervision3d.materials.special.LineMaterial;
   import org.papervision3d.objects.DisplayObject3D;
   
   public class Lines3D extends Vertices3D
   {
      
      private var _material:ILineDrawer;
      
      public var lines:Array;
      
      public function Lines3D(material:LineMaterial = null, name:String = null)
      {
         super(null,name);
         if(!material)
         {
            this.material = new LineMaterial();
         }
         else
         {
            this.material = material;
         }
         init();
      }
      
      private function init() : void
      {
         this.lines = new Array();
      }
      
      public function removeAllLines() : void
      {
         while(lines.length > 0)
         {
            removeLine(lines[0]);
         }
      }
      
      public function addLine(line:Line3D) : void
      {
         lines.push(line);
         line.instance = this;
         if(geometry.vertices.indexOf(line.v0) == -1)
         {
            geometry.vertices.push(line.v0);
         }
         if(geometry.vertices.indexOf(line.v1) == -1)
         {
            geometry.vertices.push(line.v1);
         }
         if(line.cV)
         {
            if(geometry.vertices.indexOf(line.cV) == -1)
            {
               geometry.vertices.push(line.cV);
            }
         }
      }
      
      public function addNewSegmentedLine(size:Number, segments:Number, x0:Number, y0:Number, z0:Number, x1:Number, y1:Number, z1:Number) : Array
      {
         var line:Line3D = null;
         var nv:Vertex3D = null;
         var xStep:Number = (x1 - x0) / segments;
         var yStep:Number = (y1 - y0) / segments;
         var zStep:Number = (z1 - z0) / segments;
         var newLines:Array = new Array();
         var pv:Vertex3D = new Vertex3D(x0,y0,z0);
         for(var n:Number = 0; n <= segments; n++)
         {
            nv = new Vertex3D(x0 + xStep * n,y0 + yStep * n,z0 + zStep * n);
            line = new Line3D(this,material as LineMaterial,size,pv,nv);
            addLine(line);
            newLines.push(line);
            pv = nv;
         }
         return newLines;
      }
      
      public function removeLine(line:Line3D) : void
      {
         var lineindex:int = lines.indexOf(line);
         if(lineindex > -1)
         {
            lines.splice(lineindex,1);
         }
         else
         {
            PaperLogger.warning("Papervision3D Lines3D.removeLine : WARNING removal of non-existant line attempted. ");
         }
      }
      
      override public function project(parent:DisplayObject3D, renderSessionData:RenderSessionData) : Number
      {
         var line3D:Line3D = null;
         var screenZ:Number = NaN;
         var rc:RenderLine = null;
         super.project(parent,renderSessionData);
         for each(line3D in lines)
         {
            if(renderSessionData.viewPort.lineCuller.testLine(line3D))
            {
               rc = line3D.renderCommand;
               rc.renderer = line3D.material;
               rc.size = line3D.size;
               screenZ += rc.screenZ = (line3D.v0.vertex3DInstance.z + line3D.v1.vertex3DInstance.z) / 2;
               rc.v0 = line3D.v0.vertex3DInstance;
               rc.v1 = line3D.v1.vertex3DInstance;
               renderSessionData.renderer.addToRenderList(rc);
            }
         }
         return screenZ / (lines.length + 1);
      }
      
      public function addNewLine(size:Number, x0:Number, y0:Number, z0:Number, x1:Number, y1:Number, z1:Number) : Line3D
      {
         var line:Line3D = new Line3D(this,material as LineMaterial,size,new Vertex3D(x0,y0,z0),new Vertex3D(x1,y1,z1));
         addLine(line);
         return line;
      }
   }
}

