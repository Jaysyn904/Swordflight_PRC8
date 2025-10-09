void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_descamp");

 GiveGoldToCreature(oPC,1000);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(GetModule(),"MAINQUEST",3);
}
