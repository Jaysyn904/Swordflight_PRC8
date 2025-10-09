void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_nathkar");
 int nQuest=GetLocalInt(GetModule(),"NATHKAR");

 if (nQuest < 5)
  CreateItemOnObject("orcuskey001",oPC);

 AddJournalQuestEntry("j_nathkar",5,oPC);
 SetLocalInt(GetModule(),"NATHKAR",6);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
 GiveXPToCreature(oPC,nXP);
}
