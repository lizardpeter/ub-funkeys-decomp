class org.as2lib.env.out.Out extends org.as2lib.core.BasicClass implements org.as2lib.env.out.HierarchicalOut, org.as2lib.env.out.ConfigurableOut
{
   var broadcaster;
   var level;
   var name;
   var parent;
   static var staticBroadcaster;
   static var ALL = new org.as2lib.env.out.level.AllLevel();
   static var DEBUG = new org.as2lib.env.out.level.DebugLevel();
   static var INFO = new org.as2lib.env.out.level.InfoLevel();
   static var WARNING = new org.as2lib.env.out.level.WarningLevel();
   static var ERROR = new org.as2lib.env.out.level.ErrorLevel();
   static var FATAL = new org.as2lib.env.out.level.FatalLevel();
   static var NONE = new org.as2lib.env.out.level.NoneLevel();
   function Out(name)
   {
      super();
      if(name === undefined)
      {
         this.level = ALL;
      }
      this.name = name;
      this.broadcaster = org.as2lib.env.out.OutConfig.getEventBroadcasterFactory().createEventBroadcaster();
   }
   static function getOut()
   {
      var o = new org.as2lib.env.overload.Overload(this);
      o.addHandler([String],getOutByName);
      o.addHandler([String,org.as2lib.env.out.OutFactory],getOutByNameAndFactory);
      return o.forward(arguments);
   }
   static function getOutByName(name)
   {
      return org.as2lib.env.out.OutRepositoryManager.getRepository().getOutByName(name);
   }
   static function getOutByNameAndFactory(name, factory)
   {
      return org.as2lib.env.out.OutRepositoryManager.getRepository().getOutByNameAndFactory(name,factory);
   }
   static function getRootOut(Void)
   {
      return org.as2lib.env.out.OutRepositoryManager.getRepository().getRootOut();
   }
   static function addStaticHandler(aHandler)
   {
      if(!staticBroadcaster)
      {
         staticBroadcaster = org.as2lib.env.out.OutConfig.getEventBroadcasterFactory().createEventBroadcaster();
      }
      staticBroadcaster.addListener(aHandler);
   }
   static function removeStaticHandler(aHandler)
   {
      staticBroadcaster.removeListener(aHandler);
   }
   function getParent(Void)
   {
      return this.parent;
   }
   function setParent(parent)
   {
      this.parent = parent;
   }
   function getName(Void)
   {
      return this.name;
   }
   function setLevel(newLevel)
   {
      this.level = newLevel;
   }
   function getLevel(Void)
   {
      if(!this.level)
      {
         return this.getParent().getLevel();
      }
      return this.level;
   }
   function addHandler(aHandler)
   {
      this.broadcaster.addListener(aHandler);
   }
   function removeHandler(aHandler)
   {
      this.broadcaster.removeListener(aHandler);
   }
   function removeAllHandler(Void)
   {
      this.broadcaster.removeAllListener();
   }
   function getAllHandler(Void)
   {
      return this.broadcaster.getAllListener();
   }
   function isEnabled(level)
   {
      if(this.getLevel() == level)
      {
         return true;
      }
      return this.getLevel() instanceof org.as2lib.env.reflect.ClassInfo.forInstance(level).getType();
   }
   function isLogEnabled(Void)
   {
      return this.isEnabled(ALL);
   }
   function isDebugEnabled(Void)
   {
      return this.isEnabled(DEBUG);
   }
   function isInfoEnabled(Void)
   {
      return this.isEnabled(INFO);
   }
   function isWarningEnabled(Void)
   {
      return this.isEnabled(WARNING);
   }
   function isErrorEnabled(Void)
   {
      return this.isEnabled(ERROR);
   }
   function isFatalEnabled(Void)
   {
      return this.isEnabled(FATAL);
   }
   function log(message)
   {
      this.level.log(message,this.broadcaster,staticBroadcaster);
   }
   function debug(message)
   {
      this.level.debug(message,this.broadcaster,staticBroadcaster);
   }
   function info(message)
   {
      this.level.info(message,this.broadcaster,staticBroadcaster);
   }
   function warning(message)
   {
      this.level.warning(message,this.broadcaster,staticBroadcaster);
   }
   function error(message)
   {
      this.level.error(message,this.broadcaster,staticBroadcaster);
   }
   function fatal(message)
   {
      this.level.fatal(message,this.broadcaster,staticBroadcaster);
   }
}
