package org.papervision3d.core.geom.renderables
{
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import org.papervision3d.core.render.command.IRenderListItem;
   import org.papervision3d.core.render.command.RenderParticle;
   import org.papervision3d.materials.special.ParticleMaterial;
   
   public class Particle extends AbstractRenderable implements IRenderable
   {
      
      public var size:Number;
      
      public var renderScale:Number;
      
      public var vertex3D:Vertex3D;
      
      public var renderRect:Rectangle;
      
      public var rotationZ:Number = 0;
      
      public var renderCommand:RenderParticle;
      
      public var drawMatrix:Matrix;
      
      public var material:ParticleMaterial;
      
      public function Particle(material:ParticleMaterial, size:Number = 1, x:Number = 0, y:Number = 0, z:Number = 0)
      {
         super();
         this.material = material;
         this.size = size;
         this.renderCommand = new RenderParticle(this);
         this.renderRect = new Rectangle();
         vertex3D = new Vertex3D(x,y,z);
         drawMatrix = new Matrix();
      }
      
      public function updateRenderRect() : void
      {
         material.updateRenderRect(this);
      }
      
      public function set x(x:Number) : void
      {
         vertex3D.x = x;
      }
      
      public function set y(y:Number) : void
      {
         vertex3D.y = y;
      }
      
      public function set z(z:Number) : void
      {
         vertex3D.z = z;
      }
      
      public function get y() : Number
      {
         return vertex3D.y;
      }
      
      public function get z() : Number
      {
         return vertex3D.z;
      }
      
      override public function getRenderListItem() : IRenderListItem
      {
         return renderCommand;
      }
      
      public function get x() : Number
      {
         return vertex3D.x;
      }
   }
}

