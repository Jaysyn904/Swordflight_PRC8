void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_sewer1");
 int nXPdead=nXP/2;

 GiveXPToCreature(oPC,nXPdead);
 GiveGoldToCreature(oPC,75);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
