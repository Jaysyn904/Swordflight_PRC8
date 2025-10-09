void main()
{
 object oPC=GetPCSpeaker();
 int nGuard=GetLocalInt(GetModule(),"WATCHHQAREA");

 CreateItemOnObject("hamadletter001",oPC);
 AddJournalQuestEntry("j_galhadr",2,oPC);
 AddJournalQuestEntry("j_fireorder",1,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);

 if (nGuard==FALSE)
  {
   SetLocalInt(GetModule(),"WATCHHQAREA",TRUE);
   SendMessageToPC(oPC,"You now have access to the City Watch Headquarters Area.");
  }

}
