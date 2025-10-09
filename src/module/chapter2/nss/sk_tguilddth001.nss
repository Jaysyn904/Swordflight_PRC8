void main()
{
 object oPC=GetFirstPC();

 AddJournalQuestEntry("j_rajar",3,oPC);
 ExecuteScript("nw_c2_default7", OBJECT_SELF);
}
