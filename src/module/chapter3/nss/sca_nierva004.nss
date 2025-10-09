void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_dark");

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
