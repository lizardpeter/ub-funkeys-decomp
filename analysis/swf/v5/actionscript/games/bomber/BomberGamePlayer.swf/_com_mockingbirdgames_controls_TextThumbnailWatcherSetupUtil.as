package
{
   import com.mockingbirdgames.controls.TextThumbnail;
   import flash.display.Sprite;
   import mx.binding.IWatcherSetupUtil;
   import mx.binding.PropertyWatcher;
   import mx.core.IFlexModuleFactory;
   
   public class _com_mockingbirdgames_controls_TextThumbnailWatcherSetupUtil extends Sprite implements IWatcherSetupUtil
   {
      
      public function _com_mockingbirdgames_controls_TextThumbnailWatcherSetupUtil()
      {
         super();
      }
      
      public static function init(param1:IFlexModuleFactory) : void
      {
         TextThumbnail.watcherSetupUtil = new _com_mockingbirdgames_controls_TextThumbnailWatcherSetupUtil();
      }
      
      public function setup(param1:Object, param2:Function, param3:Array, param4:Array) : void
      {
         param4[0] = new PropertyWatcher("resource",{"propertyChange":true},[param3[2],param3[4],param3[1],param3[3],param3[5],param3[0]],param2);
         param4[2] = new PropertyWatcher("color",{"propertyChange":true},[param3[1]],null);
         param4[4] = new PropertyWatcher("italic",{"propertyChange":true},[param3[3]],null);
         param4[3] = new PropertyWatcher("bold",{"propertyChange":true},[param3[2]],null);
         param4[1] = new PropertyWatcher("message",{"propertyChange":true},[param3[0]],null);
         param4[5] = new PropertyWatcher("underline",{"propertyChange":true},[param3[4]],null);
         param4[0].updateParent(param1);
         param4[0].addChild(param4[2]);
         param4[0].addChild(param4[4]);
         param4[0].addChild(param4[3]);
         param4[0].addChild(param4[1]);
         param4[0].addChild(param4[5]);
      }
   }
}

