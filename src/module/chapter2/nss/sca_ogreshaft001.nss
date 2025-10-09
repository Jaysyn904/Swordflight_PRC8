void main()
{
 object oPC=GetPCSpeaker();
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 10;
 int nXP=125-nPenalty;
 object oJump=GetObjectByTag("wp_mmrope002");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nXP < 15)
  {
   nXP=15;
  }

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
 AssignCommand(oPC,JumpToObject(oJump));
 DelayCommand(2.0,FloatingTextStringOnCreature("You climb to the top of the shaft!",oPC));
}
