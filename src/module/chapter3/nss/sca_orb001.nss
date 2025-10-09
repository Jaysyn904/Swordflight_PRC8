void main()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(OBJECT_SELF,"REWARDDONE");
 int nReward=GetLocalInt(OBJECT_SELF,"MYXP");
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");

 if (nDone==FALSE)
  {
   SendMessageToPC(oPC,sMessage);
   GiveXPToCreature(oPC,nReward);
   SetLocalInt(OBJECT_SELF,"REWARDDONE",TRUE);
  }

 PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
