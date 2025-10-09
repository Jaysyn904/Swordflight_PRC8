void main()
{
 object oPC=GetLastUsedBy();

 if (GetIsPC(oPC))
  AddJournalQuestEntry("j_bgbook",1,oPC);
}
