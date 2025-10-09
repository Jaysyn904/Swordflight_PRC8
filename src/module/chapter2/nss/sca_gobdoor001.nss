void main()
{
 object oPC=GetFirstPC();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_dryad");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 location lGorav=GetLocation(GetObjectByTag("wp_goravpt001"));

 if (nQuest >= 2 && nDone==FALSE)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"gorav002",lGorav);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
