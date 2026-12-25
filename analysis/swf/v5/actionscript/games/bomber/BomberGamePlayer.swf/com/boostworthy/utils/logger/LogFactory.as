package com.boostworthy.utils.logger
{
   import com.boostworthy.collections.HashMap;
   import com.boostworthy.collections.iterators.IIterator;
   import com.boostworthy.core.IDisposable;
   
   public class LogFactory implements IDisposable
   {
      
      private static var c_objInstance:LogFactory;
      
      private var m_uLevel:uint;
      
      private var m_objLogHash:HashMap;
      
      public function LogFactory(param1:SingletonEnforcer)
      {
         super();
         init();
      }
      
      public static function getInstance() : LogFactory
      {
         if(c_objInstance == null)
         {
            c_objInstance = new LogFactory(new SingletonEnforcer());
         }
         return c_objInstance;
      }
      
      protected function init() : void
      {
         m_uLevel = LogSettings.DEFAULT_LOG_LEVEL;
         m_objLogHash = new HashMap();
      }
      
      public function getLog(param1:String) : ILog
      {
         if(m_objLogHash.containsKey(param1))
         {
            return m_objLogHash.get(param1) as ILog;
         }
         m_objLogHash.put(param1,new Log(param1,m_uLevel));
         return m_objLogHash.get(param1) as ILog;
      }
      
      public function setLevel(param1:uint) : void
      {
         m_uLevel = param1;
         var _loc2_:IIterator = m_objLogHash.getValueIterator();
         while(_loc2_.hasNext())
         {
            _loc2_.next().setLevel(m_uLevel);
         }
      }
      
      public function getLevel() : uint
      {
         return m_uLevel;
      }
      
      public function dispose() : void
      {
         m_objLogHash.dispose();
      }
   }
}

class SingletonEnforcer
{
   
   public function SingletonEnforcer()
   {
      super();
   }
}
