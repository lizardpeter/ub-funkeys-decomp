package org.papervision3d.materials
{
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Graphics;
   import flash.display.Stage;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import org.papervision3d.core.log.PaperLogger;
   import org.papervision3d.core.render.command.RenderTriangle;
   import org.papervision3d.core.render.data.RenderSessionData;
   import org.papervision3d.core.render.draw.ITriangleDrawer;
   import org.papervision3d.core.render.material.IUpdateAfterMaterial;
   import org.papervision3d.core.render.material.IUpdateBeforeMaterial;
   
   public class MovieMaterial extends BitmapMaterial implements ITriangleDrawer, IUpdateBeforeMaterial, IUpdateAfterMaterial
   {
      
      public var movieTransparent:Boolean;
      
      private var quality:String;
      
      private var materialIsUsed:Boolean = false;
      
      private var stage:Stage;
      
      private var autoClipRect:Rectangle;
      
      public var allowAutoResize:Boolean = false;
      
      public var movie:DisplayObject;
      
      private var movieAnimated:Boolean;
      
      protected var recreateBitmapInSuper:Boolean;
      
      private var userClipRect:Rectangle;
      
      public function MovieMaterial(movieAsset:DisplayObject = null, transparent:Boolean = false, animated:Boolean = false, precise:Boolean = false, rect:Rectangle = null)
      {
         super();
         movieTransparent = transparent;
         this.animated = animated;
         this.precise = precise;
         userClipRect = rect;
         if(movieAsset)
         {
            texture = movieAsset;
         }
      }
      
      protected function createBitmapFromSprite(asset:DisplayObject) : BitmapData
      {
         movie = asset;
         initBitmap(movie);
         drawBitmap();
         bitmap = super.createBitmap(bitmap);
         return bitmap;
      }
      
      public function set rect(clipRect:Rectangle) : void
      {
         userClipRect = clipRect;
         createBitmapFromSprite(movie);
      }
      
      public function updateAfterRender(renderSessionData:RenderSessionData) : void
      {
         if(movieAnimated == true && materialIsUsed == true)
         {
            drawBitmap();
            if(recreateBitmapInSuper)
            {
               bitmap = super.createBitmap(bitmap);
               recreateBitmapInSuper = false;
            }
         }
      }
      
      public function set animated(status:Boolean) : void
      {
         movieAnimated = status;
      }
      
      public function drawBitmap() : void
      {
         var stageQuality:String = null;
         bitmap.fillRect(bitmap.rect,fillColor);
         if(Boolean(stage) && Boolean(quality))
         {
            stageQuality = stage.quality;
            stage.quality = quality;
         }
         var clipRect:Rectangle = rect;
         var trans:Matrix = new Matrix(1,0,0,1,-clipRect.x,-clipRect.y);
         bitmap.draw(movie,trans,movie.transform.colorTransform,null);
         if(!userClipRect)
         {
            autoClipRect = movie.getBounds(movie);
         }
         if(Boolean(stage) && Boolean(quality))
         {
            stage.quality = stageQuality;
         }
      }
      
      override public function get texture() : Object
      {
         return this._texture;
      }
      
      public function updateBeforeRender(renderSessionData:RenderSessionData) : void
      {
         var mWidth:int = 0;
         var mHeight:int = 0;
         materialIsUsed = false;
         if(movieAnimated)
         {
            if(userClipRect)
            {
               mWidth = int(userClipRect.width + 0.5);
               mHeight = int(userClipRect.height + 0.5);
            }
            else
            {
               mWidth = int(movie.width + 0.5);
               mHeight = int(movie.height + 0.5);
            }
            if(allowAutoResize && (mWidth != bitmap.width || mHeight != bitmap.height))
            {
               initBitmap(movie);
               recreateBitmapInSuper = true;
            }
         }
      }
      
      protected function initBitmap(asset:DisplayObject) : void
      {
         if(bitmap)
         {
            bitmap.dispose();
         }
         if(userClipRect)
         {
            bitmap = new BitmapData(int(userClipRect.width + 0.5),int(userClipRect.height + 0.5),movieTransparent,fillColor);
         }
         else if(asset.width == 0 || asset.height == 0)
         {
            bitmap = new BitmapData(256,256,movieTransparent,fillColor);
         }
         else
         {
            bitmap = new BitmapData(int(asset.width + 0.5),int(asset.height + 0.5),movieTransparent,fillColor);
         }
      }
      
      public function get animated() : Boolean
      {
         return movieAnimated;
      }
      
      public function get rect() : Rectangle
      {
         var clipRect:Rectangle = userClipRect || autoClipRect;
         if(!clipRect && Boolean(movie))
         {
            clipRect = movie.getBounds(movie);
         }
         return clipRect;
      }
      
      override public function set texture(asset:Object) : void
      {
         if(asset is DisplayObject == false)
         {
            PaperLogger.error("MovieMaterial.texture requires a Sprite to be passed as the object");
            return;
         }
         bitmap = createBitmapFromSprite(DisplayObject(asset));
         _texture = asset;
      }
      
      override public function drawTriangle(tri:RenderTriangle, graphics:Graphics, renderSessionData:RenderSessionData, altBitmap:BitmapData = null, altUV:Matrix = null) : void
      {
         materialIsUsed = true;
         super.drawTriangle(tri,graphics,renderSessionData,altBitmap,altUV);
      }
      
      public function setQuality(quality:String, stage:Stage, updateNow:Boolean = true) : void
      {
         this.quality = quality;
         this.stage = stage;
         if(updateNow)
         {
            createBitmapFromSprite(movie);
         }
      }
   }
}

