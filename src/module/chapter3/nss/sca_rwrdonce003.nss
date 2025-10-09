void main()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(GetArea(OBJECT_SELF),"REWARDDONE");
 int nReward=GetLocalInt(OBJECT_SELF,"MYXP");
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");

 if (nDone==FALSE)
  {
   SendMessageToPC(oPC,sMessage);
   GiveXPToCreature(oPC,nReward);
   SetLocalInt(GetArea(OBJECT_SELF),"REWARDDONE",TRUE);
  }
}
