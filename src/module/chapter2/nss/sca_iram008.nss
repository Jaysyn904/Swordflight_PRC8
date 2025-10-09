void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_monk");
 int nState=GetLocalInt(OBJECT_SELF,"MONKSTATE");
 int nAlign=GetLawChaosValue(oPC);

 SetLocalInt(OBJECT_SELF,"MONKSTATE",nState+1);
 AdjustAlignment(oPC,ALIGNMENT_LAWFUL,1);

 if (nAlign==100)
  GiveXPToCreature(oPC,(nXP/3)+5);

 else
  GiveXPToCreature(oPC,nXP/3);
}
