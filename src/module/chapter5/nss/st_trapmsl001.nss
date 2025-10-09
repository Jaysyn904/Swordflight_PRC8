void main()
{
 object oEnter=GetEnteringObject();
 string sArea=GetLocalString(OBJECT_SELF,"MYAREA");
 object oArea=GetObjectByTag(sArea);
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oZapper=GetObjectByTag("pl_zaptrap"+sID);
 int nActive=GetLocalInt(oZapper,"X2_L_PLC_ACTIVATED_STATE");
 int nField=GetLocalInt(oArea,"INFIELD"+sID);

 if (GetObjectType(oEnter) != OBJECT_TYPE_CREATURE)
  return;

 if (GetFactionEqual(oEnter,OBJECT_SELF))
  return;

 if (!GetIsObjectValid(oZapper))
  return;

 /*if (nActive==FALSE)
  {
   AssignCommand(oZapper,ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
   SetLocalInt(oZapper,"X2_L_PLC_ACTIVATED_STATE",TRUE);
  }*/

 if (nField < 1)
  {
   DelayCommand(1.0,ExecuteScript("st_trapmsl003",oZapper));
  }

 SetLocalInt(oArea,"INFIELD"+sID,nField+1);
}
