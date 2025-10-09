void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_dwarfhate");

 GiveGoldToCreature(oPC,100);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
