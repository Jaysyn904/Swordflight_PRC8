void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_ilmt");

 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 SendMessageToPC(oPC,"You have completed all of Nasirak's missions.");
 GiveXPToCreature(oPC,nXP/2);
}
