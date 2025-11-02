void main()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(OBJECT_SELF,"REWARDDONE2");
 int nReward=GetLocalInt(OBJECT_SELF,"MYXP");
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");

 if (nDone==FALSE)
  {
   SendMessageToPC(oPC,sMessage);
   GiveXPToCreature(oPC,25+nReward);
   SetLocalInt(OBJECT_SELF,"REWARDDONE2",TRUE);
  }
}
