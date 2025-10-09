void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_sharslave");

 GiveXPToCreature(oPC,nXP/2);
 SendMessageToPC(oPC,"You have saved the life of this slave.");
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
