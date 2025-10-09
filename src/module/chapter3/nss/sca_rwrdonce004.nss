void main()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(OBJECT_SELF,"REWARDDONE");
 int nReward=GetLocalInt(OBJECT_SELF,"MYXP");

 if (nReward < 1)
  nReward=25;

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,nReward);
   SetLocalInt(OBJECT_SELF,"REWARDDONE",TRUE);
  }
}
