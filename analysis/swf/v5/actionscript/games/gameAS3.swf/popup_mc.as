package
{
   import flash.accessibility.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   
   use namespace namespace1;
   use namespace namespace2;
   use namespace namespace3;
   use namespace namespace4;
   use namespace namespace5;
   use namespace namespace6;
   use namespace namespace7;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol15")]
   public dynamic class popup_mc extends MovieClip
   {
      
      public var _txt:TextField;
      
      public var back_btn:SimpleButton;
      
      public var yes_btn:SimpleButton;
      
      public var no_btn:SimpleButton;
      
      public function popup_mc()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         this.back_btn.useHandCursor = false;
      }
   }
}

namespace namespace1 = "adobe.utils";
namespace namespace2 = "flash.desktop";
namespace namespace3 = "flash.printing";
namespace namespace4 = "flash.profiler";
namespace namespace5 = "flash.sampler";
namespace namespace6 = "flash.text.engine";
namespace namespace7 = "flash.xml";
