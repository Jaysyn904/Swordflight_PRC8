void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_warehouse");
 int nAlign=GetAlignmentGoodEvil(oPC);

 GiveGoldToCreature(oPC,5000);
 GiveXPToCreature(oPC,nXP/3);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);

 if (nAlign==ALIGNMENT_EVIL)
  AddJournalQuestEntry("j_warehouse",4,oPC);

 else
  AddJournalQuestEntry("j_warehouse",3,oPC);
}
