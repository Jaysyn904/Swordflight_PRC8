void main()
{
 object oPC=GetEnteringObject();
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");
 int nReward=GetLocalInt(OBJECT_SELF,"MYREWARD");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   AssignCommand(oPC,SpeakString(sMessage));
   GiveXPToCreature(oPC,nReward);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
