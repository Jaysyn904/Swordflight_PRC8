void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_pirateB");
 object oOchA=GetObjectByTag("ochiram001");
 object oOchB=GetObjectByTag("ochiram002");

 AddJournalQuestEntry("j_pirateB",10,oPC);
 SendMessageToPC(oPC,"With your help, a second band of pirates has been eliminated.");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",7);
 SetLocalInt(oOchA,"PCTALK",5);
 SetLocalInt(oOchB,"PCTALK",3);
}
