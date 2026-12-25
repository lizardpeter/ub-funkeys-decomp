class gs.OverwriteManager
{
   static var enabled;
   static var mode;
   static var version = 0.992;
   static var NONE = 0;
   static var ALL = 1;
   static var AUTO = 2;
   static var CONCURRENT = 3;
   function OverwriteManager()
   {
   }
   static function init($mode)
   {
      if(gs.TweenLite.version < 9.21)
      {
         trace("TweenLite warning: Your TweenLite class needs to be updated to work with OverwriteManager (or you may need to clear your ASO files). Please download and install the latest version from http://www.tweenlite.com.");
      }
      gs.TweenLite.overwriteManager = gs.OverwriteManager;
      mode = $mode != undefined ? $mode : 2;
      enabled = true;
      return mode;
   }
   static function manageOverwrites($tween, $targetTweens)
   {
      var _loc8_ = $tween.vars;
      var _loc10_ = _loc8_.overwrite != undefined ? Number(_loc8_.overwrite) : mode;
      if(_loc10_ < 2 || $targetTweens == undefined)
      {
         return undefined;
      }
      var _loc6_ = $tween.startTime;
      var _loc4_ = [];
      var _loc2_;
      var _loc1_;
      var _loc3_;
      _loc2_ = $targetTweens.length - 1;
      while(_loc2_ > -1)
      {
         _loc3_ = $targetTweens[_loc2_];
         if(_loc3_ != $tween && _loc3_.startTime <= _loc6_ && _loc3_.startTime + _loc3_.duration * 1000 / _loc3_.combinedTimeScale > _loc6_)
         {
            _loc4_[_loc4_.length] = _loc3_;
         }
         _loc2_ = _loc2_ - 1;
      }
      if(_loc4_.length == 0)
      {
         return undefined;
      }
      var _loc5_;
      if(_loc10_ == AUTO)
      {
         _loc5_ = {};
         for(_loc1_ in _loc8_)
         {
            if(!(_loc1_ == "ease" || _loc1_ == "delay" || _loc1_ == "overwrite" || _loc1_ == "onComplete" || _loc1_ == "onCompleteParams" || _loc1_ == "runBackwards" || _loc1_ == "persist" || _loc1_ == "onUpdate" || _loc1_ == "onUpdateParams" || _loc1_ == "timeScale" || _loc1_ == "onStart" || _loc1_ == "onStartParams" || _loc1_ == "renderOnStart" || _loc1_ == "proxiedEase" || _loc1_ == "easeParams" || _loc1_ == "onCompleteAll" || _loc1_ == "onCompleteAllParams" || _loc1_ == "yoyo" || _loc1_ == "loop"))
            {
               _loc5_[_loc1_] = 1;
               if(_loc1_ == "removeTint")
               {
                  _loc5_.tint = 1;
               }
               else if(_loc1_ == "autoAlpha")
               {
                  _loc5_.alpha = 1;
                  _loc5_._visible = 1;
               }
            }
         }
         _loc2_ = _loc4_.length - 1;
         while(_loc2_ > -1)
         {
            _loc4_[_loc2_].killVars(_loc5_);
            _loc2_ = _loc2_ - 1;
         }
      }
      else
      {
         _loc2_ = _loc4_.length - 1;
         while(_loc2_ > -1)
         {
            _loc4_[_loc2_].enabled = false;
            _loc2_ = _loc2_ - 1;
         }
      }
   }
   static function killVars($killVars, $vars, $tweens, $subTweens, $filters)
   {
      var _loc1_;
      _loc1_ = $subTweens.length - 1;
      while(_loc1_ > -1)
      {
         if($killVars[$subTweens[_loc1_].name] != undefined)
         {
            $subTweens.splice(_loc1_,1);
         }
         _loc1_ = _loc1_ - 1;
      }
      _loc1_ = $tweens.length - 1;
      while(_loc1_ > -1)
      {
         if($killVars[$tweens[_loc1_][4]] != undefined)
         {
            $tweens.splice(_loc1_,1);
         }
         _loc1_ = _loc1_ - 1;
      }
      _loc1_ = $filters.length - 1;
      while(_loc1_ > -1)
      {
         if($killVars[$filters[_loc1_].name] != undefined)
         {
            $filters.splice(_loc1_,1);
         }
         _loc1_ = _loc1_ - 1;
      }
      for(var _loc6_ in $killVars)
      {
         delete $vars[_loc6_];
      }
   }
}
