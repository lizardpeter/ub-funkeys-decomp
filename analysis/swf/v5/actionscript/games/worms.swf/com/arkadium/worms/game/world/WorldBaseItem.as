package com.arkadium.worms.game.world
{
   import com.arkadium.worms.common.SoundManager;
   import com.arkadium.worms.game.utils.SWFLibrary;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.BlendMode;
   import flash.display.Graphics;
   import flash.display.MovieClip;
   import flash.display.PixelSnapping;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.filters.BlurFilter;
   import flash.geom.Matrix;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol194")]
   public class WorldBaseItem extends Sprite
   {
      
      protected var _bdBase:BitmapData;
      
      private var _bmForExport:Bitmap;
      
      private var _sBodyMcName:String;
      
      protected var _bmBase:Bitmap;
      
      private var _nRadius:Number = 50;
      
      public var cp2:MovieClip;
      
      public var cp1:MovieClip;
      
      private var _mcExplode:MovieClip;
      
      public var cp3:MovieClip;
      
      private var _externalContent:* = null;
      
      private var _bFlip:Boolean = false;
      
      public function WorldBaseItem()
      {
         super();
         if(stage)
         {
            init();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,init,false,0,true);
         }
      }
      
      private function init(param1:Event = null) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,init);
         _bdBase = new BitmapData(width / scaleX,height / scaleY,true,0);
         _bdBase.draw(this);
         _bmBase = new Bitmap(_bdBase,PixelSnapping.AUTO,true);
         while(numChildren != 0)
         {
            removeChildAt(0);
         }
         addChild(_bmBase);
      }
      
      public function explosion(param1:Number, param2:Number, param3:Number = 50) : void
      {
         SoundManager.getInstance().stopSound("bomb_flying");
         SoundManager.getInstance().playSound("hit_target");
         var _loc4_:Number = param1 - this.x;
         var _loc5_:Number = param2 - this.y;
         var _loc6_:Shape = new Shape();
         var _loc7_:Graphics = _loc6_.graphics;
         _loc7_.beginFill(0,1);
         _loc7_.drawCircle(_loc4_,_loc5_,param3);
         _loc7_.endFill();
         _loc6_.filters = [new BlurFilter(1,1)];
         var _loc8_:Matrix = new Matrix();
         _loc8_.translate(_loc4_,_loc5_);
         _bdBase.draw(_loc6_,null,null,BlendMode.ERASE);
      }
      
      public function render() : void
      {
      }
      
      public function get bodyNameInLib() : String
      {
         return _sBodyMcName;
      }
      
      public function get flip() : Boolean
      {
         return _bFlip;
      }
      
      public function setBodyBitmap(param1:String, param2:String) : void
      {
         _sBodyMcName = param1;
         _externalContent = SWFLibrary.getNewInstanceOf(param1) as MovieClip;
         _bdBase = new BitmapData(_externalContent.width / scaleX,_externalContent.height / scaleY,true,0);
         var _loc3_:Matrix = new Matrix();
         if(param2 == "true")
         {
            _bFlip = true;
            _loc3_.scale(-1,1);
            _loc3_.translate(_externalContent.width,1);
         }
         _bdBase.draw(_externalContent,_loc3_);
         _bmBase = new Bitmap(_bdBase,PixelSnapping.AUTO,true);
         while(numChildren != 0)
         {
            removeChildAt(0);
         }
         if(_externalContent.cp1)
         {
            cp1 = MovieClip(_externalContent.cp1);
            cp2 = MovieClip(_externalContent.cp2);
            cp3 = MovieClip(_externalContent.cp3);
            addChild(cp1);
            addChild(cp2);
            addChild(cp3);
         }
         addChild(_bmBase);
      }
      
      public function get bitmap() : Bitmap
      {
         return new Bitmap(_bdBase);
      }
   }
}

