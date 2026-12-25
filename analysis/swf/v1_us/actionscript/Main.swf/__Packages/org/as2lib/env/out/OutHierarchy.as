class org.as2lib.env.out.OutHierarchy extends org.as2lib.core.BasicClass implements org.as2lib.env.out.OutRepository
{
   var defaultFactory;
   var outs;
   var root;
   function OutHierarchy(root)
   {
      super();
      this.root = root;
      this.outs = new org.as2lib.data.holder.map.PrimitiveTypeMap();
   }
   function getDefaultFactory(Void)
   {
      if(!this.defaultFactory)
      {
         this.defaultFactory = new org.as2lib.env.out.DefaultOutFactory();
      }
      return this.defaultFactory;
   }
   function setDefaultFactory(defaultFactory)
   {
      this.defaultFactory = defaultFactory;
   }
   function getOut()
   {
      var _loc3_ = new org.as2lib.env.overload.Overload(this);
      _loc3_.addHandler([String],this.getOutByName);
      _loc3_.addHandler([String,org.as2lib.env.out.OutFactory],this.getOutByNameAndFactory);
      return _loc3_.forward(arguments);
   }
   function getOutByName(name)
   {
      return this.getOutByNameAndFactory(name,this.getDefaultFactory());
   }
   function getOutByNameAndFactory(name, factory)
   {
      var _loc2_ = this.outs["get"](name);
      var _loc4_;
      if(!_loc2_)
      {
         _loc2_ = factory.createOut(name);
         this.outs.put(name,_loc2_);
         this.updateParents(_loc2_);
      }
      else if(_loc2_ instanceof Array)
      {
         _loc4_ = _loc2_;
         _loc2_ = factory.createOut(name);
         this.outs.put(name,_loc2_);
         this.updateChildren(_loc4_,_loc2_);
         this.updateParents(_loc2_);
      }
      return _loc2_;
   }
   function updateParents(out)
   {
      var _loc6_ = out.getName();
      var _loc8_ = false;
      var _loc9_ = _loc6_.length;
      var _loc4_ = _loc6_.lastIndexOf(".",_loc9_ - 1);
      var _loc5_;
      var _loc3_;
      while(_loc4_ >= 0)
      {
         _loc5_ = _loc6_.substring(0,_loc4_);
         _loc3_ = this.outs["get"](_loc5_);
         if(!_loc3_)
         {
            this.outs.put(_loc5_,[out]);
         }
         else
         {
            if(_loc3_ instanceof org.as2lib.env.out.Out)
            {
               _loc8_ = true;
               out.setParent(_loc3_);
               break;
            }
            if(!(_loc3_ instanceof Array))
            {
               throw new org.as2lib.env.except.IllegalStateException("Obtained object [" + _loc3_ + "] is of an unexpected type.",this,arguments);
            }
            _loc3_.push(out);
         }
         _loc4_ = _loc6_.lastIndexOf(".",_loc4_ - 1);
      }
      if(!_loc8_)
      {
         out.setParent(this.root);
      }
   }
   function updateChildren(children, out)
   {
      var _loc4_ = children.length;
      var _loc2_ = 0;
      var _loc1_;
      while(_loc2_ < _loc4_)
      {
         _loc1_ = children[_loc2_];
         if(!org.as2lib.util.StringUtil.startsWith(_loc1_.getParent().getName(),out.getName()))
         {
            out.setParent(_loc1_.getParent());
            _loc1_.setParent(out);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getRootOut(Void)
   {
      return this.root;
   }
}
