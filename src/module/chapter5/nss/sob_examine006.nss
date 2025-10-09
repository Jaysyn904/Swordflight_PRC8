//Make PC read the description on a placeable when he interacts with it
void main()
{
 object oPC=GetLastUsedBy();
 object oExamine=OBJECT_SELF;
 int nDone=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tazakar");

 AssignCommand(oPC,ActionExamine(oExamine));

 if (nDone < 1)
  AddJournalQuestEntry("j_tazakar",1,oPC);
}
