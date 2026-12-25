package org.papervision3d.core.proto
{
   import flash.display.BitmapData;
   import flash.display.Graphics;
   import flash.events.EventDispatcher;
   import flash.geom.Matrix;
   import flash.utils.Dictionary;
   import org.papervision3d.core.render.command.RenderTriangle;
   import org.papervision3d.core.render.data.RenderSessionData;
   import org.papervision3d.core.render.draw.ITriangleDrawer;
   import org.papervision3d.core.render.material.MaterialManager;
   import org.papervision3d.materials.WireframeMaterial;
   import org.papervision3d.objects.DisplayObject3D;
   
   public class MaterialObject3D extends EventDispatcher implements ITriangleDrawer
   {
      
      private static var _totalMaterialObjects:Number = 0;
      
      public static var DEFAULT_COLOR:int = 0;
      
      public static var DEBUG_COLOR:int = 16711935;
      
      public var widthOffset:Number = 0;
      
      public var name:String;
      
      public var heightOffset:Number = 0;
      
      public var fillAlpha:Number = 0;
      
      public var fillColor:Number = DEFAULT_COLOR;
      
      public var id:Number;
      
      protected var objects:Dictionary;
      
      public var baked:Boolean = false;
      
      public var invisible:Boolean = false;
      
      public var smooth:Boolean = false;
      
      public var bitmap:BitmapData;
      
      public var lineAlpha:Number = 0;
      
      public var lineColor:Number = DEFAULT_COLOR;
      
      public var lineThickness:Number = 1;
      
      public var interactive:Boolean = false;
      
      public var oneSide:Boolean = true;
      
      public var opposite:Boolean = false;
      
      public var maxU:Number;
      
      public var tiled:Boolean = false;
      
      public var maxV:Number;
      
      public function MaterialObject3D()
      {
         super();
         this.id = _totalMaterialObjects++;
         MaterialManager.registerMaterial(this);
         objects = new Dictionary(true);
      }
      
      public static function get DEFAULT() : MaterialObject3D
      {
         var defMaterial:MaterialObject3D = new WireframeMaterial();
         defMaterial.lineColor = 16777215 * Math.random();
         defMaterial.lineAlpha = 1;
         defMaterial.fillColor = DEFAULT_COLOR;
         defMaterial.fillAlpha = 1;
         defMaterial.doubleSided = false;
         return defMaterial;
      }
      
      public static function get DEBUG() : MaterialObject3D
      {
         var defMaterial:MaterialObject3D = new MaterialObject3D();
         defMaterial.lineColor = 16777215 * Math.random();
         defMaterial.lineAlpha = 1;
         defMaterial.fillColor = DEBUG_COLOR;
         defMaterial.fillAlpha = 0.37;
         defMaterial.doubleSided = true;
         return defMaterial;
      }
      
      public function getObjectList() : Dictionary
      {
         return objects;
      }
      
      override public function toString() : String
      {
         return "[MaterialObject3D] bitmap:" + this.bitmap + " lineColor:" + this.lineColor + " fillColor:" + fillColor;
      }
      
      public function drawRT(rt:RenderTriangle, graphics:Graphics, renderSessionData:RenderSessionData) : void
      {
      }
      
      public function get doubleSided() : Boolean
      {
         return !this.oneSide;
      }
      
      public function unregisterObject(displayObject3D:DisplayObject3D) : void
      {
         if(Boolean(objects) && Boolean(objects[displayObject3D]))
         {
            objects[displayObject3D] = null;
         }
      }
      
      public function set doubleSided(double:Boolean) : void
      {
         this.oneSide = !double;
      }
      
      public function registerObject(displayObject3D:DisplayObject3D) : void
      {
         objects[displayObject3D] = true;
      }
      
      public function updateBitmap() : void
      {
      }
      
      public function clone() : MaterialObject3D
      {
         var cloned:MaterialObject3D = new MaterialObject3D();
         cloned.copy(this);
         return cloned;
      }
      
      public function isUpdateable() : Boolean
      {
         return !baked;
      }
      
      public function copy(material:MaterialObject3D) : void
      {
         this.bitmap = material.bitmap;
         this.smooth = material.smooth;
         this.lineColor = material.lineColor;
         this.lineAlpha = material.lineAlpha;
         this.fillColor = material.fillColor;
         this.fillAlpha = material.fillAlpha;
         this.oneSide = material.oneSide;
         this.opposite = material.opposite;
         this.invisible = material.invisible;
         this.name = material.name;
         this.maxU = material.maxU;
         this.maxV = material.maxV;
      }
      
      public function destroy() : void
      {
         objects = null;
         bitmap = null;
         MaterialManager.unRegisterMaterial(this);
      }
      
      public function drawTriangle(tri:RenderTriangle, graphics:Graphics, renderSessionData:RenderSessionData, altBitmap:BitmapData = null, altUV:Matrix = null) : void
      {
      }
   }
}

