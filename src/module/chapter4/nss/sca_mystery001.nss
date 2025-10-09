void main()
{
 object oPC=GetPCSpeaker();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oPort=GetObjectByTag("pl_portpillar301");
 int nXP=GetJournalQuestExperience("j_portalb");

 AddJournalQuestEntry("j_portalb",1,oPC);
 GiveXPToCreature(oPC,nXP/6);
 CreateItemOnObject("roguestone001",oPC,2);
 SetLocalInt(oPort,"PCTALK",1);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
