package
{
   import com.mockingbirdgames.controls.SpriteThumbnail;
   import flash.display.Sprite;
   import mx.binding.IWatcherSetupUtil;
   import mx.binding.PropertyWatcher;
   import mx.core.IFlexModuleFactory;
   
   public class _com_mockingbirdgames_controls_SpriteThumbnailWatcherSetupUtil extends Sprite implements IWatcherSetupUtil
   {
      
      public function _com_mockingbirdgames_controls_SpriteThumbnailWatcherSetupUtil()
      {
         super();
      }
      
      public static function init(param1:IFlexModuleFactory) : void
      {
         SpriteThumbnail.watcherSetupUtil = new _com_mockingbirdgames_controls_SpriteThumbnailWatcherSetupUtil();
      }
      
      public function setup(param1:Object, param2:Function, param3:Array, param4:Array) : void
      {
         param4[0] = new PropertyWatcher("width",{"widthChanged":true},[param3[0]],param2);
         param4[1] = new PropertyWatcher("height",{"heightChanged":true},[param3[1]],param2);
         param4[0].updateParent(param1);
         param4[1].updateParent(param1);
      }
   }
}

