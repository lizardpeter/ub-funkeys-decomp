package
{
   import flash.utils.ByteArray;
   import mx.core.MovieClipLoaderAsset;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol37")]
   public class RecycleGamekitApp__embed_css_recycle_winner_swf_1817224813 extends MovieClipLoaderAsset
   {
      
      private static var bytes:ByteArray = null;
      
      public var dataClass:Class = RecycleGamekitApp__embed_css_recycle_winner_swf_1817224813_dataClass;
      
      public function RecycleGamekitApp__embed_css_recycle_winner_swf_1817224813()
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

