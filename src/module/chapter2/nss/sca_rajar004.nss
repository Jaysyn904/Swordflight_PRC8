void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_assassinA");
 int nDeath=GetLocalInt(GetModule(),"TGMURDERA");
 object oMerchant=GetNearestObjectByTag("guildthief006");

 if (nDeath==FALSE)
  {
   GiveGoldToCreature(oPC,500);
  }

 GiveXPToCreature(oPC,nXP);
 SetLocalInt(GetModule(),"TGMURDERA",0);
 SetLocalInt(oMerchant,"PCTALK",1);
}
