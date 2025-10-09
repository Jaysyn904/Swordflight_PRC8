void main()
{
 object oPC=GetFirstPC();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nXP=GetJournalQuestExperience("j_duergar");
 object oPort=GetObjectByTag("pl_portal008");
 object oPillar=GetObjectByTag("pl_portpillar201");

 SetLocalInt(oPort,"PCTALK",0);
 SetLocalInt(oPillar,"PCTALK",2);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 AddJournalQuestEntry("j_duergar",1,oPC);
 AddJournalQuestEntry("j_portalc",1,oPC);
 GiveXPToCreature(oPC,nXP/6);
}
