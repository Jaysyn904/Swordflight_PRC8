void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 location lDest=GetLocation(GetObjectByTag("wp_blockskip101"));
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 int nReward=nXP-nPenalty;

 if (nReward < 1)
  {
   nReward=1;
  }

 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 GiveXPToCreature(oPC,nReward);
 AssignCommand(oPC,JumpToLocation(lDest));
 AssignCommand(oZar,JumpToLocation(lDest));
}
