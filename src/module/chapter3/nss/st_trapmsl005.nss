void main()
{
 object oExit=GetExitingObject();
 string sArea=GetLocalString(OBJECT_SELF,"MYAREA");
 object oArea=GetObjectByTag(sArea);
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 int nField=GetLocalInt(oArea,"INFIELD"+sID)-1;

 if (GetObjectType(oExit) != OBJECT_TYPE_CREATURE)
  return;

 if (GetFactionEqual(oExit,OBJECT_SELF))
  return;

 SetLocalInt(oArea,"INFIELD"+sID,nField);
}
