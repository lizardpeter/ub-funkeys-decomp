package com.mockingbirdgames.controls
{
   import com.mockingbirdgames.document.BackgroundResource;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.filters.DropShadowFilter;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import mx.containers.Canvas;
   import mx.events.PropertyChangeEvent;
   import mx.events.ResizeEvent;
   
   public class BackgroundThumbnail extends Canvas
   {
      
      private var _spinner:Spinner;
      
      private var _resource:BackgroundResource;
      
      private var _bitmap:Bitmap;
      
      public function BackgroundThumbnail()
      {
         super();
         width = height = 64;
         mouseChildren = false;
         addEventListener(ResizeEvent.RESIZE,handleResize,false,0,true);
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         _spinner = new Spinner();
         _spinner.visible = false;
         _spinner.width = unscaledWidth;
         _spinner.height = unscaledHeight;
         addChild(_spinner);
         _bitmap = new Bitmap();
         rawChildren.addChild(_bitmap);
         filters = [new DropShadowFilter(1,45,0,0.5)];
      }
      
      private function set _341064690resource(param1:BackgroundResource) : void
      {
         if(param1 == _resource)
         {
            return;
         }
         if(_resource)
         {
            _resource.removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleResourcePropertyChange);
         }
         _resource = param1;
         if(_resource)
         {
            _resource.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleResourcePropertyChange,false,0,true);
         }
         regenerateThumbnail();
      }
      
      private function regenerateThumbnail() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Matrix = null;
         var _loc3_:Rectangle = null;
         _spinner.visible = false;
         if(Boolean(resource) && Boolean(resource.bitmapData))
         {
            if(_bitmap.bitmapData)
            {
               _bitmap.bitmapData.dispose();
            }
            _bitmap.bitmapData = new BitmapData(unscaledWidth,unscaledHeight,false,3355443);
            _loc1_ = unscaledHeight / resource.bitmapData.height;
            if(_loc1_ * resource.bitmapData.width < unscaledWidth)
            {
               _loc1_ = unscaledWidth / resource.bitmapData.width;
            }
            _loc2_ = new Matrix();
            _loc2_.translate(0,-resource.bitmapData.height + unscaledHeight / _loc1_);
            _loc2_.scale(_loc1_,_loc1_);
            _loc3_ = null;
            _bitmap.bitmapData.draw(resource.bitmapData,_loc2_,null,null,_loc3_,true);
         }
         else if(resource)
         {
            _spinner.visible = true;
         }
         else
         {
            _bitmap.bitmapData = null;
            _bitmap.scrollRect = null;
         }
      }
      
      public function get resource() : BackgroundResource
      {
         return _resource;
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         var _loc3_:Number = getStyle("cornerRadius");
         var _loc4_:Shape = mask as Shape;
         if(_loc4_)
         {
            _loc4_.graphics.clear();
         }
         else
         {
            _loc4_ = new Shape();
            _loc4_.visible = false;
            rawChildren.addChild(_loc4_);
            mask = _loc4_;
         }
         _loc4_.graphics.beginFill(16777215);
         _loc4_.graphics.drawRoundRect(0,0,param1,param2,_loc3_ * 2,_loc3_ * 2);
         _loc4_.graphics.endFill();
      }
      
      private function handleResourcePropertyChange(param1:PropertyChangeEvent) : void
      {
         if(param1.property == "bitmapData")
         {
            regenerateThumbnail();
         }
      }
      
      private function handleResize(param1:ResizeEvent) : void
      {
         _spinner.width = unscaledWidth;
         _spinner.height = unscaledHeight;
         regenerateThumbnail();
      }
      
      [Bindable(event="propertyChange")]
      public function set resource(param1:BackgroundResource) : void
      {
         var _loc2_:Object = this.resource;
         if(_loc2_ !== param1)
         {
            this._341064690resource = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"resource",_loc2_,param1));
         }
      }
   }
}

