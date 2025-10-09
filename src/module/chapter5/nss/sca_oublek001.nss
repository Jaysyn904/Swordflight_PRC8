void main()
{
 object oPC=GetPCSpeaker();

 AddJournalQuestEntry("j_bountyA",1,oPC);
 AddJournalQuestEntry("j_vitiare",2,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
