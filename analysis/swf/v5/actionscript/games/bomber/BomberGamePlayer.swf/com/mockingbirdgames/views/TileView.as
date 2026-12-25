package com.mockingbirdgames.views
{
   import com.mockingbirdgames.document.BackgroundResource;
   import com.mockingbirdgames.document.Tile;
   import com.mockingbirdgames.engine.SceneManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import mx.events.PropertyChangeEvent;
   
   public class TileView extends Bitmap
   {
      
      private var _depth:Number = 0;
      
      private var _backgroundResource:BackgroundResource;
      
      private var _tile:Tile;
      
      private var sceneManager:SceneManager;
      
      public function TileView(param1:SceneManager, param2:Tile)
      {
         super();
         this.sceneManager = param1;
         _tile = param2;
         name = "tileView" + param2.id;
         x = param2.x;
         y = param2.y;
         rotation = param2.rotation;
         scaleX = param2.scaleX;
         scaleY = param2.scaleY;
         sourceRect = param2.sourceRect;
         depth = param2.depth;
         backgroundResource = param1.modelLocator.resourceLibrary.getBackgroundResourceById(param2.resourceId);
         param2.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleTilePropertyChange,false,0,true);
         addEventListener(Event.ADDED,handleAddedToParent,false,0,true);
      }
      
      public function get depth() : Number
      {
         return _depth;
      }
      
      public function set depth(param1:Number) : void
      {
         _depth = param1;
         applyDepth();
      }
      
      private function updateTileBackgroundAsset() : void
      {
         if(backgroundResource)
         {
            backgroundBitmap = backgroundResource.bitmapData;
         }
         else
         {
            backgroundBitmap = null;
         }
      }
      
      public function get layerId() : String
      {
         return tile.layerId;
      }
      
      public function get tile() : Tile
      {
         return tile;
      }
      
      private function handleResourcePropertyChange(param1:PropertyChangeEvent) : void
      {
         updateTileBackgroundAsset();
      }
      
      private function handleTilePropertyChange(param1:PropertyChangeEvent) : void
      {
         if(param1.property == "id")
         {
            name = "tileView" + tile.id;
         }
         else if(param1.property == "x")
         {
            x = tile.x;
         }
         else if(param1.property == "y")
         {
            y = tile.y;
         }
         else if(param1.property == "rotation")
         {
            rotation = tile.rotation;
         }
         else if(param1.property == "scaleX")
         {
            scaleX = tile.scaleX;
         }
         else if(param1.property == "scaleY")
         {
            scaleY = tile.scaleY;
         }
         else if(param1.property == "sourceRect")
         {
            sourceRect = tile.sourceRect;
         }
         else if(param1.property == "depth")
         {
            depth = tile.depth;
         }
         else if(param1.property == "backgroundResourceId")
         {
            backgroundResource = sceneManager.modelLocator.resourceLibrary.getBackgroundResourceById(tile.resourceId);
         }
      }
      
      private function handleAddedToParent(param1:Event) : void
      {
         if(param1.target == this)
         {
            applyDepth();
         }
      }
      
      private function applyDepth() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         if(parent)
         {
            do
            {
               _loc1_ = 0;
               _loc2_ = 0;
               while(_loc2_ < parent.numChildren - 1)
               {
                  _loc3_ = parent.getChildAt(_loc2_);
                  _loc4_ = _loc3_ is TileView ? TileView(_loc3_).depth : 0;
                  _loc5_ = parent.getChildAt(_loc2_ + 1);
                  _loc6_ = _loc5_ is TileView ? TileView(_loc5_).depth : 0;
                  if(_loc4_ > _loc6_)
                  {
                     _loc1_++;
                     parent.swapChildrenAt(_loc2_,_loc2_ + 1);
                  }
                  _loc2_++;
               }
            }
            while(_loc1_ > 0);
         }
      }
      
      private function set backgroundResource(param1:BackgroundResource) : void
      {
         if(_backgroundResource != param1)
         {
            if(_backgroundResource)
            {
               _backgroundResource.removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleResourcePropertyChange);
            }
            _backgroundResource = param1;
            if(_backgroundResource)
            {
               _backgroundResource.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleResourcePropertyChange,false,0,true);
            }
            updateTileBackgroundAsset();
         }
      }
      
      public function set backgroundBitmap(param1:BitmapData) : void
      {
         bitmapData = param1;
      }
      
      public function get id() : String
      {
         return tile.id;
      }
      
      private function get backgroundResource() : BackgroundResource
      {
         return _backgroundResource;
      }
      
      public function get backgroundBitmap() : BitmapData
      {
         return bitmapData;
      }
      
      public function set sourceRect(param1:Rectangle) : void
      {
         scrollRect = param1.clone();
      }
      
      public function get sourceRect() : Rectangle
      {
         return scrollRect;
      }
   }
}

