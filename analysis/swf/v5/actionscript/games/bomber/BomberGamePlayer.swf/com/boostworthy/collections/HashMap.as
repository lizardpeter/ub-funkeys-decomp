package com.boostworthy.collections
{
   import com.boostworthy.collections.iterators.ForwardArrayIterator;
   import com.boostworthy.collections.iterators.IIterator;
   import com.boostworthy.collections.iterators.IteratorType;
   import com.boostworthy.collections.iterators.ReverseArrayIterator;
   import com.boostworthy.core.Global;
   import com.boostworthy.core.IDisposable;
   
   public class HashMap implements ICollection, IDisposable
   {
      
      protected var m_aKeys:Array;
      
      protected var m_aValues:Array;
      
      public function HashMap(param1:Object = null)
      {
         super();
         init(param1);
      }
      
      public function containsKey(param1:Object) : Boolean
      {
         return searchForKey(param1) != Global.NULL_INDEX;
      }
      
      public function remove(param1:Object) : void
      {
         var _loc2_:int = searchForKey(param1);
         if(_loc2_ != Global.NULL_INDEX)
         {
            m_aKeys.splice(_loc2_,1);
            m_aValues.splice(_loc2_,1);
         }
      }
      
      public function getValueIterator(param1:uint = 2) : IIterator
      {
         if(param1 == IteratorType.ARRAY_FORWARD)
         {
            return new ForwardArrayIterator(m_aValues.concat());
         }
         if(param1 == IteratorType.ARRAY_REVERSE)
         {
            return new ReverseArrayIterator(m_aValues.concat());
         }
         return new ForwardArrayIterator(m_aValues.concat());
      }
      
      public function getIterator(param1:uint = 2) : IIterator
      {
         return getValueIterator(param1);
      }
      
      public function putMap(param1:Object) : void
      {
         var _loc2_:String = null;
         for(_loc2_ in param1)
         {
            put(_loc2_,param1[_loc2_]);
         }
      }
      
      public function put(param1:Object, param2:Object) : void
      {
         remove(param1);
         m_aKeys.push(param1);
         m_aValues.push(param2);
      }
      
      protected function init(param1:Object) : void
      {
         dispose();
         if(param1 != null)
         {
            putMap(param1);
         }
      }
      
      public function get length() : uint
      {
         return m_aKeys.length;
      }
      
      public function get(param1:Object) : Object
      {
         var _loc2_:int = searchForKey(param1);
         if(_loc2_ != Global.NULL_INDEX)
         {
            return m_aValues[_loc2_];
         }
         return null;
      }
      
      public function getKeyIterator(param1:uint = 2) : IIterator
      {
         if(param1 == IteratorType.ARRAY_FORWARD)
         {
            return new ForwardArrayIterator(m_aKeys.concat());
         }
         if(param1 == IteratorType.ARRAY_REVERSE)
         {
            return new ReverseArrayIterator(m_aKeys.concat());
         }
         return new ForwardArrayIterator(m_aKeys.concat());
      }
      
      public function clone() : HashMap
      {
         var _loc1_:HashMap = new HashMap();
         var _loc2_:int = int(m_aKeys.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_.put(m_aKeys[_loc3_],m_aValues[_loc3_]);
            _loc3_++;
         }
         return _loc1_;
      }
      
      protected function searchForKey(param1:Object) : int
      {
         var _loc2_:int = int(m_aKeys.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(m_aKeys[_loc3_] === param1)
            {
               return _loc3_;
            }
            _loc3_++;
         }
         return Global.NULL_INDEX;
      }
      
      public function dispose() : void
      {
         m_aKeys = new Array();
         m_aValues = new Array();
      }
   }
}

