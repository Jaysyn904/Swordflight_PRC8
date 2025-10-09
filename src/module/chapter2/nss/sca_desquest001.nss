void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_descamp");

 SendMessageToPC(oPC,"You have made progress in tracking and eliminating the menace threatening the desert camp.");
 GiveXPToCreature(oPC,nXP/10);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
