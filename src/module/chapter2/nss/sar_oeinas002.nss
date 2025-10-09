

void main()
{
 object oPC=GetEnteringObject();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_inasletter");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oInas=GetObjectByTag("inas001");
 location lJump=GetLocation(GetObjectByTag("wp_inaspt001"));
 object oSpwnA=GetObjectByTag("wp_senkspwn101");
 object oSpwnB=GetObjectByTag("wp_senkspwn107");

 if (!GetIsPC(oPC))
  return;

 if (nQuest==6 && nDone==FALSE)
  {
   SetLocalInt(oInas,"PCTALK",3);
   AssignCommand(oInas,ClearAllActions());
   AssignCommand(oInas,JumpToLocation(lJump));
   CreateObject(OBJECT_TYPE_CREATURE,"kalad001",GetLocation(oSpwnA));
   CreateObject(OBJECT_TYPE_CREATURE,"aide101",GetLocation(oSpwnB));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
