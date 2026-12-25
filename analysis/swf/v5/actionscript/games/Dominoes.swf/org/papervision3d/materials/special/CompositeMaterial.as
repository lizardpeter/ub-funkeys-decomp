package org.papervision3d.materials.special
{
   import flash.display.BitmapData;
   import flash.display.Graphics;
   import flash.geom.Matrix;
   import org.papervision3d.core.material.TriangleMaterial;
   import org.papervision3d.core.proto.MaterialObject3D;
   import org.papervision3d.core.render.command.RenderTriangle;
   import org.papervision3d.core.render.data.RenderSessionData;
   import org.papervision3d.core.render.draw.ITriangleDrawer;
   import org.papervision3d.objects.DisplayObject3D;
   
   public class CompositeMaterial extends TriangleMaterial implements ITriangleDrawer
   {
      
      public var materials:Array;
      
      public function CompositeMaterial()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         materials = new Array();
      }
      
      override public function registerObject(displayObject3D:DisplayObject3D) : void
      {
         var material:MaterialObject3D = null;
         super.registerObject(displayObject3D);
         for each(material in materials)
         {
            material.registerObject(displayObject3D);
         }
      }
      
      override public function drawTriangle(tri:RenderTriangle, graphics:Graphics, renderSessionData:RenderSessionData, altBitmap:BitmapData = null, altUV:Matrix = null) : void
      {
         var n:MaterialObject3D = null;
         for each(n in materials)
         {
            if(!n.invisible)
            {
               n.drawTriangle(tri,graphics,renderSessionData);
            }
         }
      }
      
      public function removeAllMaterials() : void
      {
         materials = new Array();
      }
      
      override public function unregisterObject(displayObject3D:DisplayObject3D) : void
      {
         var material:MaterialObject3D = null;
         super.unregisterObject(displayObject3D);
         for each(material in materials)
         {
            material.unregisterObject(displayObject3D);
         }
      }
      
      public function removeMaterial(material:MaterialObject3D) : void
      {
         materials.splice(materials.indexOf(material),1);
      }
      
      public function addMaterial(material:MaterialObject3D) : void
      {
         var object:Object = null;
         var do3d:DisplayObject3D = null;
         materials.push(material);
         for(object in objects)
         {
            do3d = object as DisplayObject3D;
            material.registerObject(do3d);
         }
      }
   }
}

