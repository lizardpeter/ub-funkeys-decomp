package
{
   import flash.utils.ByteArray;
   import mx.core.MovieClipLoaderAsset;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol39")]
   public class RecycleGamePlayer__embed_css_recycle_winner_swf_1817224813 extends MovieClipLoaderAsset
   {
      
      private static var bytes:ByteArray = null;
      
      public var dataClass:Class = RecycleGamePlayer__embed_css_recycle_winner_swf_1817224813_dataClass;
      
      public function RecycleGamePlayer__embed_css_recycle_winner_swf_1817224813()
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

