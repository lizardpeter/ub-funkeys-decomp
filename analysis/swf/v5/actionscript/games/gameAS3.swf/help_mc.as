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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol36")]
   public dynamic class help_mc extends MovieClip
   {
      
      public var ok_btn:SimpleButton;
      
      public var back_btn:SimpleButton;
      
      public var sliderBg_mc:MovieClip;
      
      public var help_txt:TextField;
      
      public var slider_mc:MovieClip;
      
      public var howto_txt:TextField;
      
      public function help_mc()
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
