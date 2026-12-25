package
{
   import flash.utils.ByteArray;
   import mx.core.MovieClipLoaderAsset;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol29")]
   public class BomberGamekitApp__embed_css_bomber_winner_swf_1972958801 extends MovieClipLoaderAsset
   {
      
      private static var bytes:ByteArray = null;
      
      public var dataClass:Class = BomberGamekitApp__embed_css_bomber_winner_swf_1972958801_dataClass;
      
      public function BomberGamekitApp__embed_css_bomber_winner_swf_1972958801()
      {
         super();
         initialWidth = 16000 / 20;
         initialHeight = 12000 / 20;
      }
      
      override public function get movieClipData() : ByteArray
      {
         if(bytes == null)
         {
            bytes = ByteArray(new dataClass());
         }
         return bytes;
      }
   }
}

