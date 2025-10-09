void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_sewer1");
 int nXPdead=nXP/2;

 GiveXPToCreature(oPC,nXPdead);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
