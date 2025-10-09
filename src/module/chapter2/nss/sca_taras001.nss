void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_imp");

 SendMessageToPC(oPC,"You have convinced Taras to be a more careful and responsible spellcaster.");
 GiveXPToCreature(oPC,nXP/5);
}
