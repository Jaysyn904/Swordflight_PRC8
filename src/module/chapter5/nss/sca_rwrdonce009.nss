void main()
{
 object oPC=GetPCSpeaker();
 int nReward=40;
 int nDone=GetLocalInt(OBJECT_SELF,"REWARDDONE");

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,nReward);
   SetLocalInt(OBJECT_SELF,"REWARDDONE",TRUE);
  }
}
