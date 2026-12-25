package org.papervision3d.core.render.data
{
   import flash.display.Graphics;
   import flash.geom.Rectangle;
   import org.papervision3d.core.render.command.RenderableListItem;
   import org.papervision3d.objects.DisplayObject3D;
   
   public final class QuadTreeNode
   {
      
      public var parent:QuadTreeNode;
      
      public var create:Function;
      
      private var level:int;
      
      public var righttopFlag:Boolean;
      
      public var hasContent:Boolean = false;
      
      public var rightbottom:QuadTreeNode;
      
      public var righttop:QuadTreeNode;
      
      public var rightbottomFlag:Boolean;
      
      public var onlysource:DisplayObject3D;
      
      public var xdiv:Number;
      
      private var halfheight:Number;
      
      public var center:Array;
      
      public var maxlevel:int = 4;
      
      private var render_center_length:int = -1;
      
      public var onlysourceFlag:Boolean = true;
      
      private var render_center_index:int = -1;
      
      private var halfwidth:Number;
      
      public var lefttop:QuadTreeNode;
      
      public var ydiv:Number;
      
      public var leftbottom:QuadTreeNode;
      
      public var lefttopFlag:Boolean;
      
      public var leftbottomFlag:Boolean;
      
      public function QuadTreeNode(xdiv:Number, ydiv:Number, width:Number, height:Number, level:int, parent:QuadTreeNode = null, maxLevel:uint = 4)
      {
         super();
         this.level = level;
         this.xdiv = xdiv;
         this.ydiv = ydiv;
         halfwidth = width / 2;
         halfheight = height / 2;
         this.parent = parent;
         this.maxlevel = maxLevel;
      }
      
      public function reset(xdiv:Number, ydiv:Number, width:Number, height:Number, maxLevel:uint) : void
      {
         this.xdiv = xdiv;
         this.ydiv = ydiv;
         halfwidth = width / 2;
         halfheight = height / 2;
         lefttopFlag = false;
         leftbottomFlag = false;
         righttopFlag = false;
         rightbottomFlag = false;
         onlysourceFlag = true;
         onlysource = null;
         render_center_length = -1;
         render_center_index = -1;
         hasContent = false;
         maxlevel = maxLevel;
      }
      
      public function push(pri:RenderableListItem) : void
      {
         hasContent = true;
         if(onlysourceFlag)
         {
            if(onlysource != null && onlysource != pri.instance)
            {
               onlysourceFlag = false;
            }
            onlysource = pri.instance;
         }
         if(level < maxlevel)
         {
            if(pri.maxX <= xdiv)
            {
               if(pri.maxY <= ydiv)
               {
                  if(lefttop == null)
                  {
                     lefttopFlag = true;
                     lefttop = new QuadTreeNode(xdiv - halfwidth / 2,ydiv - halfheight / 2,halfwidth,halfheight,level + 1,this,maxlevel);
                  }
                  else if(!lefttopFlag)
                  {
                     lefttopFlag = true;
                     lefttop.reset(xdiv - halfwidth / 2,ydiv - halfheight / 2,halfwidth,halfheight,maxlevel);
                  }
                  lefttop.push(pri);
                  return;
               }
               if(pri.minY >= ydiv)
               {
                  if(leftbottom == null)
                  {
                     leftbottomFlag = true;
                     leftbottom = new QuadTreeNode(xdiv - halfwidth / 2,ydiv + halfheight / 2,halfwidth,halfheight,level + 1,this,maxlevel);
                  }
                  else if(!leftbottomFlag)
                  {
                     leftbottomFlag = true;
                     leftbottom.reset(xdiv - halfwidth / 2,ydiv + halfheight / 2,halfwidth,halfheight,maxlevel);
                  }
                  leftbottom.push(pri);
                  return;
               }
            }
            else if(pri.minX >= xdiv)
            {
               if(pri.maxY <= ydiv)
               {
                  if(righttop == null)
                  {
                     righttopFlag = true;
                     righttop = new QuadTreeNode(xdiv + halfwidth / 2,ydiv - halfheight / 2,halfwidth,halfheight,level + 1,this,maxlevel);
                  }
                  else if(!righttopFlag)
                  {
                     righttopFlag = true;
                     righttop.reset(xdiv + halfwidth / 2,ydiv - halfheight / 2,halfwidth,halfheight,maxlevel);
                  }
                  righttop.push(pri);
                  return;
               }
               if(pri.minY >= ydiv)
               {
                  if(rightbottom == null)
                  {
                     rightbottomFlag = true;
                     rightbottom = new QuadTreeNode(xdiv + halfwidth / 2,ydiv + halfheight / 2,halfwidth,halfheight,level + 1,this,maxlevel);
                  }
                  else if(!rightbottomFlag)
                  {
                     rightbottomFlag = true;
                     rightbottom.reset(xdiv + halfwidth / 2,ydiv + halfheight / 2,halfwidth,halfheight,maxlevel);
                  }
                  rightbottom.push(pri);
                  return;
               }
            }
         }
         if(center == null)
         {
            center = new Array();
         }
         center.push(pri);
         pri.quadrant = this;
      }
      
      public function render(limit:Number, renderSessionData:RenderSessionData, graphics:Graphics) : void
      {
         var pri:RenderableListItem = null;
         if(render_center_length == -1)
         {
            if(center != null)
            {
               render_center_length = center.length;
               if(render_center_length > 1)
               {
                  center.sortOn("screenZ",Array.DESCENDING | Array.NUMERIC);
               }
            }
            else
            {
               render_center_length = 0;
            }
            render_center_index = 0;
         }
         while(render_center_index < render_center_length)
         {
            pri = center[render_center_index];
            if(pri.screenZ < limit)
            {
               break;
            }
            render_other(pri.screenZ,renderSessionData,graphics);
            pri.render(renderSessionData,graphics);
            renderSessionData.viewPort.lastRenderList.push(pri);
            var _loc6_:int = int(render_center_index + 1);
            render_center_index = _loc6_;
         }
         if(render_center_index == render_center_length)
         {
            center = null;
         }
         render_other(limit,renderSessionData,graphics);
      }
      
      public function getRect() : Rectangle
      {
         return new Rectangle(xdiv,ydiv,halfwidth * 2,halfheight * 2);
      }
      
      private function render_other(limit:Number, renderSessionData:RenderSessionData, graphics:Graphics) : void
      {
         if(lefttopFlag)
         {
            lefttop.render(limit,renderSessionData,graphics);
         }
         if(leftbottomFlag)
         {
            leftbottom.render(limit,renderSessionData,graphics);
         }
         if(righttopFlag)
         {
            righttop.render(limit,renderSessionData,graphics);
         }
         if(rightbottomFlag)
         {
            rightbottom.render(limit,renderSessionData,graphics);
         }
      }
   }
}

