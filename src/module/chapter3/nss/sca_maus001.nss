void main()
{
 object oPC=GetPCSpeaker();
 int nJXP=GetJournalQuestExperience("j_arnsar");
 int nKill=GetLocalInt(GetModule(),"GUARDKILL");
 int nPenaltyA=nKill*25;
 int nPenaltyB=nKill*250;
 int nXP=nJXP-nPenaltyA;
 int nGold=8000-nPenaltyB;
 object oDoorA=GetObjectByTag("dr_arnsar001");
 object oDoorB=GetObjectByTag("dr_arnsar003");
 object oDoorC=GetObjectByTag("dr_arnsar005");

 GiveGoldToCreature(oPC,nGold);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);

 AssignCommand(oDoorA,ActionCloseDoor(oDoorA));
 AssignCommand(oDoorA,ActionCloseDoor(oDoorB));
 AssignCommand(oDoorA,ActionCloseDoor(oDoorC));
 SetLockKeyRequired(oDoorA);
 SetLockKeyRequired(oDoorB);
 SetLockKeyRequired(oDoorC);
 SetLocked(oDoorA,TRUE);
 SetLocked(oDoorB,TRUE);
 SetLocked(oDoorC,TRUE);
 SetLocalInt(oDoorA,"PCTALK",2);
 SetLocalInt(oDoorB,"PCTALK",2);
 SetLocalInt(oDoorC,"PCTALK",2);

 if (nKill > 0)
  FloatingTextStringOnCreature("Your reward has been reduced as a result of killing additional people at the Arnsar Manor.",oPC);
}
