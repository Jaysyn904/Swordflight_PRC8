void main()
{
 object oPC=GetPCSpeaker();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nCount < 1)
  {
   AddJournalQuestEntry("j_holysymbola",1,oPC);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }
}
