void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_redwizard");

 CreateItemOnObject("redwizkey001",oPC);
 GiveXPToCreature(oPC,nXP/2);
}
