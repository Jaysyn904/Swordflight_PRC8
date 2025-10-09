void main()
{
 object oExit=GetExitingObject();
 string sArea=GetLocalString(OBJECT_SELF,"MYAREA");
 object oArea=GetObjectByTag(sArea);
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oZapper=GetObjectByTag("pl_zaptrap"+sID);
 int nActive=GetLocalInt(oZapper,"X2_L_PLC_ACTIVATED_STATE");
 int nField=GetLocalInt(oArea,"INFIELD"+sID)-1;

 if (GetObjectType(oExit) != OBJECT_TYPE_CREATURE)
  return;

 if (GetFactionEqual(oExit,OBJECT_SELF))
  return;

 /*if (nActive==TRUE && nField < 1)
  {
   AssignCommand(oZapper,ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE));
   SetLocalInt(oZapper,"X2_L_PLC_ACTIVATED_STATE",FALSE);
  }*/

 SetLocalInt(oArea,"INFIELD"+sID,nField);
}
