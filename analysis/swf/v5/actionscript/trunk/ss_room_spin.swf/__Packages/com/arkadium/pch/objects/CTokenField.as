class com.arkadium.pch.objects.CTokenField extends com.arkadium.pch.core.CBase
{
   var bottomSpokes;
   var currWheelValue;
   var dispatchEvent;
   var isActive;
   var onEnterFrame;
   var rotationSpeed;
   var rotationSpeedStandart;
   var soundInterval;
   var speedDecreaser;
   var topSpokes;
   var totalRotation;
   var wheel;
   static var CONST_ON_RESULT = "onResult";
   var arrTokens = [100,125,175,75,200,150,50,10,200,10,75,200,5,175,200,100,10,20,50,200,75,125,175,10];
   function CTokenField()
   {
      super();
      this.arrTokens.reverse();
      this.totalRotation = 0;
      this.rotationSpeedStandart = 6;
      this.rotationSpeed = this.rotationSpeedStandart;
      this.speedDecreaser = 0.01;
      this.isActive = false;
      this.onEnterFrame = mx.utils.Delegate.create(this,this.onFieldEnterFrame);
   }
   function init()
   {
      this.topSpokes = com.arkadium.pch.managers.CControlsManager.getTopSpokes().spokesToo;
      this.bottomSpokes = com.arkadium.pch.managers.CControlsManager.getBottomSpokes().spokesToo;
      var _loc2_ = random(255);
      this.wheel._rotation += _loc2_;
      this.topSpokes._rotation += _loc2_;
      this.bottomSpokes._rotation += _loc2_;
      this.totalRotation += _loc2_;
   }
   function startRotate()
   {
      this.speedDecreaser = (random(399) + 299) / 10000;
      this.isActive = true;
   }
   function playWheelSound()
   {
      com.arkadium.pch.managers.CSoundManager.getInstance().playWheelSpinSound();
   }
   function checkResult()
   {
      var _loc2_ = this.calculateResult();
      this.dispatchEvent({type:CONST_ON_RESULT,result:this.arrTokens[23 - _loc2_]});
   }
   function calculateResult()
   {
      var _loc4_ = 360 / this.arrTokens.length;
      var _loc3_ = Math.floor(this.totalRotation - 10);
      var _loc5_ = _loc3_ % 360;
      var _loc2_ = Math.floor(_loc5_ / _loc4_);
      return _loc2_;
   }
   function onFieldEnterFrame()
   {
      if(!this.isActive)
      {
         return undefined;
      }
      if(this.currWheelValue != this.calculateResult())
      {
         this.playWheelSound();
      }
      this.currWheelValue = this.calculateResult();
      var _loc3_;
      var _loc2_;
      if(this.rotationSpeed > 0.2)
      {
         this.rotationSpeed -= this.speedDecreaser;
      }
      else
      {
         _loc3_ = 360 / this.arrTokens.length;
         _loc2_ = Math.floor(Math.abs(this.wheel._rotation % _loc3_));
         if(_loc2_ == 0)
         {
            this.rotationSpeed = 0;
         }
      }
      this.wheel._rotation += this.rotationSpeed;
      this.topSpokes._rotation += this.rotationSpeed;
      this.bottomSpokes._rotation += this.rotationSpeed;
      this.totalRotation += this.rotationSpeed;
      if(this.rotationSpeed <= 0)
      {
         this.rotationSpeed = this.rotationSpeedStandart;
         this.checkResult();
         clearInterval(this.soundInterval);
         this.isActive = false;
      }
   }
}
