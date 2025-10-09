void main()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_gnomehunt");
 int nXP=GetJournalQuestExperience("j_gnomehunt");
 object oHenchA=GetObjectByTag("zarala001");
 object oHenchB=GetObjectByTag("schnella001");

 if (nQuest < 2)
  AddJournalQuestEntry("j_gnomehunt",3,oPC);

 else if (nQuest==2)
  AddJournalQuestEntry("j_gnomehunt",6,oPC);

 else if (nQuest==4)
  AddJournalQuestEntry("j_gnomehunt",9,oPC);

 else if (nQuest==5)
  AddJournalQuestEntry("j_gnomehunt",10,oPC);

 else if (nQuest==7)
  AddJournalQuestEntry("j_gnomehunt",12,oPC);

 else if (nQuest==8)
  AddJournalQuestEntry("j_gnomehunt",13,oPC);

 else if (nQuest==11)
  AddJournalQuestEntry("j_gnomehunt",15,oPC);

 else if (nQuest > 11 && nQuest < 16)
  AddJournalQuestEntry("j_gnomehunt",16,oPC);

 GiveXPToCreature(oPC,nXP/6);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalInt(GetModule(),"KEZIBFOUND",1);

 if (GetAssociateType(oHenchA) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchA) > 10.0)
    {
     AssignCommand(oHenchA,JumpToObject(oPC));
    }

 if (GetAssociateType(oHenchB) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchB) > 10.0)
    {
     AssignCommand(oHenchB,JumpToObject(oPC));
    }
}
