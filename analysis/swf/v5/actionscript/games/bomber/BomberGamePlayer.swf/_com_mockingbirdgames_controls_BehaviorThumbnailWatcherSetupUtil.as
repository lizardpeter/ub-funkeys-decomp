package
{
   import com.mockingbirdgames.controls.BehaviorThumbnail;
   import flash.display.Sprite;
   import mx.binding.IWatcherSetupUtil;
   import mx.binding.PropertyWatcher;
   import mx.core.IFlexModuleFactory;
   
   public class _com_mockingbirdgames_controls_BehaviorThumbnailWatcherSetupUtil extends Sprite implements IWatcherSetupUtil
   {
      
      public function _com_mockingbirdgames_controls_BehaviorThumbnailWatcherSetupUtil()
      {
         super();
      }
      
      public static function init(param1:IFlexModuleFactory) : void
      {
         BehaviorThumbnail.watcherSetupUtil = new _com_mockingbirdgames_controls_BehaviorThumbnailWatcherSetupUtil();
      }
      
      public function setup(param1:Object, param2:Function, param3:Array, param4:Array) : void
      {
         param4[7] = new PropertyWatcher("fadeOut",{"propertyChange":true},[param3[6]],param2);
         param4[3] = new PropertyWatcher("width",{"widthChanged":true},[param3[1]],param2);
         param4[4] = new PropertyWatcher("height",{"heightChanged":true},[param3[2]],param2);
         param4[1] = new PropertyWatcher("resource",{"propertyChange":true},[param3[3],param3[0]],param2);
         param4[2] = new PropertyWatcher("thumbSource",{"propertyChange":true},[param3[0]],null);
         param4[5] = new PropertyWatcher("label",{"propertyChange":true},[param3[3]],null);
         param4[6] = new PropertyWatcher("fadeIn",{"propertyChange":true},[param3[5]],param2);
         param4[0] = new PropertyWatcher("assetsBaseUrl",{"propertyChange":true},[param3[0]],param2);
         param4[7].updateParent(param1);
         param4[3].updateParent(param1);
         param4[4].updateParent(param1);
         param4[1].updateParent(param1);
         param4[1].addChild(param4[2]);
         param4[1].addChild(param4[5]);
         param4[6].updateParent(param1);
         param4[0].updateParent(param1);
      }
   }
}

