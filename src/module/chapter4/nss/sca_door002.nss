void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=OBJECT_SELF;
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 int nReward=nXP-nPenalty;

 if (nReward < 1)
  {
   nReward=1;
  }

 SetLocked(oDoor,FALSE);
 AssignCommand(oDoor,ActionOpenDoor(oDoor));
 SendMessageToPC(oPC,"The door is now open.");
 GiveXPToCreature(oPC,nReward);
}
