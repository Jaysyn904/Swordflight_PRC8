void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_assassinB");
 int nDeath=GetLocalInt(GetModule(),"TGMURDERA");

 GiveGoldToCreature(oPC,3500);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(GetModule(),"TGMURDERA",0);
}
