package com.mockingbirdgames.controls
{
   import com.mockingbirdgames.document.ObjectResource;
   import com.mockingbirdgames.document.Resource;
   import com.mockingbirdgames.document.ResourceLibraryDocument;
   import com.mockingbirdgames.document.SpriteResource;
   
   public class SpriteThumbCursor extends SpriteRenderer
   {
      
      public static var sharedResource:Resource;
      
      public static var resourceLibrary:ResourceLibraryDocument;
      
      public static var scale:Number = 1;
      
      public function SpriteThumbCursor()
      {
         super();
         spriteResource = getSpriteResource(sharedResource);
         scaleX = scaleY = scale;
         alpha = 0.5;
         mouseEnabled = false;
         mouseChildren = false;
      }
      
      private function getSpriteResource(param1:Resource) : SpriteResource
      {
         if(param1 is SpriteResource)
         {
            return SpriteResource(param1);
         }
         if(param1 is ObjectResource && Boolean(resourceLibrary))
         {
            return resourceLibrary.getSpriteResourceById(ObjectResource(param1).spriteResourceId);
         }
         return null;
      }
   }
}

