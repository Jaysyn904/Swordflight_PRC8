void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_eequest");

 GiveGoldToCreature(oPC,200);
 GiveXPToCreature(oPC,nXP/2);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
