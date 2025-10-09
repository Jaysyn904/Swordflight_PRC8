void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_reevor");

 SendMessageToPC(oPC,"You sensibly chose not to waste your time on a quest more appropriately handled by first level adventurers.");
 GiveXPToCreature(oPC,nXP+5+d10());
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
