package com.boostworthy.collections
{
   import com.boostworthy.collections.iterators.ForwardArrayIterator;
   import com.boostworthy.collections.iterators.IIterator;
   import com.boostworthy.collections.iterators.IteratorType;
   import com.boostworthy.collections.iterators.ReverseArrayIterator;
   import com.boostworthy.core.Global;
   import com.boostworthy.core.IDisposable;
   
   public class Queue implements ICollection, IDisposable
   {
      
      protected var m_aData:Array;
      
      public function Queue()
      {
         super();
         dispose();
      }
      
      public function getIterator(param1:uint = 2) : IIterator
      {
         if(param1 == IteratorType.ARRAY_FORWARD)
         {
            return new ForwardArrayIterator(m_aData.concat());
         }
         if(param1 == IteratorType.ARRAY_REVERSE)
         {
            return new ReverseArrayIterator(m_aData.concat());
         }
         return new ForwardArrayIterator(m_aData.concat());
      }
      
      private function getElementIndex(param1:Object) : int
      {
         var _loc2_:int = 0;
         while(_loc2_ < m_aData.length)
         {
            if(m_aData[_loc2_] === param1)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return Global.NULL_INDEX;
      }
      
      public function get length() : uint
      {
         return m_aData.length;
      }
      
      public function removeElement(param1:Object) : void
      {
         var _loc2_:int = getElementIndex(param1);
         if(_loc2_ != Global.NULL_INDEX)
         {
            m_aData.splice(_loc2_,1);
         }
      }
      
      public function addElement(param1:Object) : void
      {
         m_aData.push(param1);
      }
      
      public function dispose() : void
      {
         m_aData = new Array();
      }
   }
}

