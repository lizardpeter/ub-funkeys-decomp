class org.as2lib.env.reflect.PackageInfo extends org.as2lib.core.BasicClass implements org.as2lib.env.reflect.CompositeMemberInfo
{
   var childAlgorithm;
   var children;
   var fullName;
   var name;
   var package;
   var parent;
   function PackageInfo(name, package, parent)
   {
      super();
      this.name = name;
      this.package = package;
      this.parent = parent;
   }
   static function forName(packageName)
   {
      if(!packageName)
      {
         return null;
      }
      var p = eval("_global." + packageName);
      if(p)
      {
         return forPackage(p);
      }
      return null;
   }
   static function forPackage(package)
   {
      if(package == null)
      {
         return null;
      }
      var _loc1_ = org.as2lib.env.reflect.ReflectConfig.getCache().getPackage(package);
      if(!_loc1_)
      {
         _loc1_ = org.as2lib.env.reflect.ReflectConfig.getPackageAlgorithm().execute(package);
      }
      return _loc1_;
   }
   function setChildAlgorithm(childAlgorithm)
   {
      this.childAlgorithm = childAlgorithm;
   }
   function getChildAlgorithm(Void)
   {
      if(!this.childAlgorithm)
      {
         this.childAlgorithm = org.as2lib.env.reflect.ReflectConfig.getChildAlgorithm();
      }
      return this.childAlgorithm;
   }
   function getName(Void)
   {
      return this.name;
   }
   function getFullName(Void)
   {
      if(this.fullName === undefined)
      {
         if(this.getParent().isRoot() || this.isRoot())
         {
            return this.fullName = this.getName();
         }
         this.fullName = this.getParent().getFullName() + "." + this.getName();
      }
      return this.fullName;
   }
   function getPackage(Void)
   {
      return this.package;
   }
   function getParent(Void)
   {
      return this.parent;
   }
   function getChildren(Void)
   {
      if(this.getPackage() == null)
      {
         return null;
      }
      if(this.children === undefined)
      {
         this.children = this.getChildAlgorithm().execute(this);
      }
      return this.children;
   }
   function getChildClasses(Void)
   {
      if(!this.getChildren())
      {
         return null;
      }
      var _loc4_ = new Array();
      var _loc5_ = this.getChildren().length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = this.getChildren()[_loc2_];
         if(_loc3_ instanceof org.as2lib.env.reflect.ClassInfo)
         {
            _loc4_[_loc4_.length] = _loc3_;
         }
         _loc2_ -= -1;
      }
      return _loc4_;
   }
   function getChildPackages(Void)
   {
      if(!this.getChildren())
      {
         return null;
      }
      var _loc4_ = new Array();
      var _loc5_ = this.getChildren().length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = this.getChildren()[_loc2_];
         if(_loc3_ instanceof org.as2lib.env.reflect.PackageInfo)
         {
            _loc4_[_loc4_.length] = _loc3_;
         }
         _loc2_ -= -1;
      }
      return _loc4_;
   }
   function getChild(child)
   {
      var _loc3_ = new org.as2lib.env.overload.Overload(this);
      _loc3_.addHandler([String],this.getChildByName);
      _loc3_.addHandler([Object],this.getChildByChild);
      return _loc3_.forward(arguments);
   }
   function getChildByName(childName)
   {
      if(childName == null)
      {
         return null;
      }
      var _loc4_ = this.getChildren();
      if(!_loc4_)
      {
         return null;
      }
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = _loc4_[_loc2_];
         if(_loc3_.getName() == childName)
         {
            return _loc3_;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getChildByChild(concreteChild)
   {
      if(concreteChild == null)
      {
         return null;
      }
      if(!this.getChildren())
      {
         return null;
      }
      if(typeof concreteChild == "function")
      {
         return this.getChildClassByClass(concreteChild);
      }
      return this.getChildPackageByPackage(concreteChild);
   }
   function getChildClass(clazz)
   {
      var _loc3_ = new org.as2lib.env.overload.Overload(this);
      _loc3_.addHandler([String],this.getChildClassByName);
      _loc3_.addHandler([Function],this.getChildClassByClass);
      return _loc3_.forward(arguments);
   }
   function getChildClassByName(className)
   {
      if(className == null)
      {
         return null;
      }
      var _loc4_ = this.getChildClasses();
      if(!_loc4_)
      {
         return null;
      }
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = _loc4_[_loc2_];
         if(_loc3_.getName() == className)
         {
            return _loc3_;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getChildClassByClass(concreteClass)
   {
      if(!concreteClass)
      {
         return null;
      }
      var _loc4_ = this.getChildClasses();
      if(!_loc4_)
      {
         return null;
      }
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = _loc4_[_loc2_];
         if(_loc3_.getType() == concreteClass)
         {
            return _loc3_;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getChildPackage(package)
   {
      var _loc3_ = new org.as2lib.env.overload.Overload(this);
      _loc3_.addHandler([String],this.getChildPackageByName);
      _loc3_.addHandler([Object],this.getChildPackageByPackage);
      return org.as2lib.env.reflect.PackageInfo(_loc3_.forward(arguments));
   }
   function getChildPackageByName(packageName)
   {
      if(packageName == null)
      {
         return null;
      }
      var _loc4_ = this.getChildPackages();
      if(!_loc4_)
      {
         return null;
      }
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = _loc4_[_loc2_];
         if(_loc3_.getName() == packageName)
         {
            return _loc3_;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getChildPackageByPackage(concretePackage)
   {
      if(concretePackage == null)
      {
         return null;
      }
      var _loc4_ = this.getChildPackages();
      if(!_loc4_)
      {
         return null;
      }
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = _loc4_[_loc2_];
         if(_loc3_.getPackage() == concretePackage)
         {
            return _loc3_;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function isRoot(Void)
   {
      return !this.getParent();
   }
   function isParentPackage(package)
   {
      if(!package)
      {
         return false;
      }
      if(package == this)
      {
         return false;
      }
      while(package)
      {
         if(package.isRoot())
         {
            return false;
         }
         package = package.getParent();
         if(package == this)
         {
            return true;
         }
      }
      return false;
   }
}
