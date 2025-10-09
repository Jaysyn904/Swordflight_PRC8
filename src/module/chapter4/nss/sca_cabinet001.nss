void main()
{
 object oPC=GetPCSpeaker();
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 int nReward=nXP-nPenalty;

 if (nReward < 1)
  {
   nReward=1;
  }

 SetLocked(OBJECT_SELF,FALSE);
 PlaySound("gui_picklockopen");
 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
