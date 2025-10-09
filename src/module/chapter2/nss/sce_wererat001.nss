void main()
{
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 location lMove=GetLocation(GetObjectByTag("wp_sewertrap101"));
 int nTrap=GetLocalInt(GetArea(OBJECT_SELF),"RATTRAP");

 if (GetLocalInt(OBJECT_SELF,"PCTALK") < 1)
  return;

 if (nTrap >= 2)
  return;

 ActionMoveToLocation(lMove,TRUE);
 SetLocalInt(GetArea(OBJECT_SELF),"RATTRAP",1);
}
