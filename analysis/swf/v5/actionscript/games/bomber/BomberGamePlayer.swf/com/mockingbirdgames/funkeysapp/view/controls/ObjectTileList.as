package com.mockingbirdgames.funkeysapp.view.controls
{
   import com.mockingbirdgames.controls.ResourceThumbnail;
   import com.mockingbirdgames.controls.SpriteThumbnail;
   import com.mockingbirdgames.document.ObjectResource;
   import com.mockingbirdgames.document.Resource;
   import com.mockingbirdgames.document.SpriteResource;
   import mx.controls.TileList;
   import mx.controls.listClasses.IListItemRenderer;
   import mx.core.ClassFactory;
   import mx.core.DragSource;
   import mx.core.IUIComponent;
   import mx.core.UIComponent;
   
   public class ObjectTileList extends TileList
   {
      
      public var dragScale:Number = 1;
      
      public function ObjectTileList()
      {
         super();
         this.itemRenderer = _ObjectTileList_ClassFactory1_c();
         this.verticalScrollPolicy = "on";
      }
      
      override public function initialize() : void
      {
         super.initialize();
      }
      
      private function _ObjectTileList_ClassFactory1_c() : ClassFactory
      {
         var _loc1_:ClassFactory = new ClassFactory();
         _loc1_.generator = ObjectTile;
         return _loc1_;
      }
      
      override protected function get dragImage() : IUIComponent
      {
         var _loc1_:ObjectResource = null;
         var _loc2_:SpriteResource = null;
         var _loc3_:IListItemRenderer = null;
         var _loc4_:UIComponent = null;
         var _loc5_:ResourceThumbnail = null;
         if(selectedItem is ObjectResource)
         {
            _loc1_ = ObjectResource(selectedItem);
            _loc2_ = SpriteThumbnail.resourceLibrary.getSpriteResourceById(_loc1_.spriteResourceId);
            _loc3_ = itemToItemRenderer(selectedItem);
            _loc4_ = new UIComponent();
            _loc5_ = new ResourceThumbnail();
            _loc5_.resource = selectedItem as Resource;
            _loc5_.width = _loc2_.frameWidth * dragScale;
            _loc5_.height = _loc2_.frameHeight * dragScale;
            _loc5_.x = listContent.leftOffset + _loc3_.x + _loc3_.mouseX - _loc5_.width / 2;
            _loc5_.y = listContent.topOffset + _loc3_.y + _loc3_.mouseY - _loc5_.height / 2;
            _loc4_.addChild(_loc5_);
            return _loc4_;
         }
         return super.dragImage;
      }
      
      override protected function addDragData(param1:Object) : void
      {
         super.addDragData(param1);
         var _loc2_:Resource = selectedItem as Resource;
         DragSource(param1).addData(_loc2_,"resource");
      }
   }
}

