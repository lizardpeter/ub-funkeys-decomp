package com.mockingbirdgames.controls
{
   import com.mockingbirdgames.document.BackgroundResource;
   import com.mockingbirdgames.document.BehaviorResource;
   import com.mockingbirdgames.document.ObjectResource;
   import com.mockingbirdgames.document.Resource;
   import com.mockingbirdgames.document.SoundResource;
   import com.mockingbirdgames.document.SpriteResource;
   import com.mockingbirdgames.document.TextResource;
   import mx.containers.Canvas;
   import mx.core.UIComponent;
   import mx.events.PropertyChangeEvent;
   
   public class ResourceThumbnail extends Canvas
   {
      
      private var cachedBackgroundThumb:BackgroundThumbnail;
      
      private var cachedUiComponent:UIComponent;
      
      private var cachedSoundThumb:SoundThumbnail;
      
      private var cachedSpriteThumb:SpriteThumbnail;
      
      private var _resourceIsDirty:Boolean = false;
      
      private var cachedBehaviorThumb:BehaviorThumbnail;
      
      private var cachedTextThumb:TextThumbnail;
      
      private var thumbnail:UIComponent;
      
      private var _resource:Resource;
      
      public function ResourceThumbnail()
      {
         super();
         width = height = 64;
         buttonMode = true;
      }
      
      private function createThumbnailFromResource(param1:Resource) : UIComponent
      {
         if(param1 is BackgroundResource)
         {
            return cachedBackgroundThumb ? cachedBackgroundThumb : (cachedBackgroundThumb = new BackgroundThumbnail());
         }
         if(param1 is SpriteResource || param1 is ObjectResource)
         {
            return cachedSpriteThumb ? cachedSpriteThumb : (cachedSpriteThumb = new SpriteThumbnail());
         }
         if(param1 is SoundResource)
         {
            return cachedSoundThumb ? cachedSoundThumb : (cachedSoundThumb = new SoundThumbnail());
         }
         if(param1 is TextResource)
         {
            return cachedTextThumb ? cachedTextThumb : (cachedTextThumb = new TextThumbnail());
         }
         if(param1 is BehaviorResource)
         {
            return cachedBehaviorThumb ? cachedBehaviorThumb : (cachedBehaviorThumb = new BehaviorThumbnail());
         }
         return cachedUiComponent ? cachedUiComponent : (cachedUiComponent = new UIComponent());
      }
      
      override protected function commitProperties() : void
      {
         updateThumbnail();
         super.commitProperties();
      }
      
      public function get resource() : Resource
      {
         return _resource;
      }
      
      [Bindable(event="propertyChange")]
      public function set resource(param1:Resource) : void
      {
         var _loc2_:Object = this.resource;
         if(_loc2_ !== param1)
         {
            this._341064690resource = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"resource",_loc2_,param1));
         }
      }
      
      private function setThumbnailResource(param1:UIComponent, param2:Resource) : void
      {
         if(param1 is BackgroundThumbnail)
         {
            BackgroundThumbnail(param1).resource = param2 as BackgroundResource;
         }
         else if(param1 is SpriteThumbnail)
         {
            SpriteThumbnail(param1).resource = param2;
         }
         else if(param1 is SoundThumbnail)
         {
            SoundThumbnail(param1).resource = param2 as SoundResource;
         }
         else if(param1 is TextThumbnail)
         {
            TextThumbnail(param1).resource = param2 as TextResource;
         }
         else if(param1 is BehaviorThumbnail)
         {
            BehaviorThumbnail(param1).resource = param2 as BehaviorResource;
         }
      }
      
      private function updateThumbnail() : void
      {
         if(_resourceIsDirty)
         {
            if(thumbnail)
            {
               removeChild(thumbnail);
               setThumbnailResource(thumbnail,null);
               thumbnail = null;
            }
            if(resource)
            {
               thumbnail = createThumbnailFromResource(resource);
               addChild(thumbnail);
               thumbnail.width = unscaledWidth;
               thumbnail.height = unscaledHeight;
               setThumbnailResource(thumbnail,resource);
            }
            _resourceIsDirty = false;
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         if(thumbnail)
         {
            thumbnail.width = param1;
            thumbnail.height = param2;
         }
      }
      
      private function set _341064690resource(param1:Resource) : void
      {
         _resource = param1;
         _resourceIsDirty = true;
         invalidateProperties();
      }
   }
}

