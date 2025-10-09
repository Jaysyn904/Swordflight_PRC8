void main()
{
 object oExit=GetExitingObject();
 string sTag=GetTag(oExit);
 int nTrap=GetLocalInt(GetArea(OBJECT_SELF),"RATTRAP");

 if (sTag=="specwererat101" && nTrap < 1)
  {
   AssignCommand(oExit,ClearAllActions());
   AssignCommand(oExit,ActionMoveToObject(GetNearestObjectByTag("wp_return_"+sTag)));
  }
}
