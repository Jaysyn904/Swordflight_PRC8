void main()
{
 object oPC=GetPCSpeaker();

 AddJournalQuestEntry("j_planarB",1,oPC);
 CreateItemOnObject("planarkey001",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
