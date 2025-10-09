void main()
{
 object oPC=GetFirstPC();
 int nFollow=GetLocalInt(OBJECT_SELF,"FOLLOW");

 if (nFollow==1 && !GetIsInCombat(OBJECT_SELF))
  ActionForceFollowObject(oPC,4.0);

 ExecuteScript("nw_c2_default1", OBJECT_SELF);
}
