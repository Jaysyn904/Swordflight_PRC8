void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You choose not to report Narum's stealing.");
 GiveXPToCreature(oPC,GetJournalQuestExperience("j_thiefservant"));
}
