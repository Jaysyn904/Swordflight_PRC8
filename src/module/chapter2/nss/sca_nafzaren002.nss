void main()
{
 object oPC=GetPCSpeaker();
 object oNarum=GetNearestObjectByTag("narum001");

 DestroyObject(oNarum);
 GiveXPToCreature(oPC,GetJournalQuestExperience("j_thiefservant"));
}
