void main()
{
 object oPC=GetPCSpeaker();
 object oWood=GetItemPossessedBy(OBJECT_SELF,"feywood001");
 int nXP=GetJournalQuestExperience("j_dryad");

 ActionGiveItem(oWood,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);

 if (GetTag(OBJECT_SELF)=="dryad003")
  {
   SendMessageToPC(oPC,"You have determined the fate of both missing dryads.");
   GiveXPToCreature(oPC,nXP);
  }

 else
  {
   GiveXPToCreature(oPC,nXP/3);
  }
}
