void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_shark");

 GiveXPToCreature(oPC,nXP);
 GiveGoldToCreature(oPC,400);
 CreateItemOnObject("alcale003",oPC);
 CreateItemOnObject("alcwine002",oPC);
 CreateItemOnObject("alcliq003",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
