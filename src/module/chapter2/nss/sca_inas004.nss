void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_inasletter");
 object oWrong=GetItemPossessedBy(oPC,"inaspaper001");

 CreateItemOnObject("inaspaper002",oPC);
 GiveXPToCreature(oPC,nXP/3);
 SetLocalInt(OBJECT_SELF,"QUEST",4);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);

 if (GetIsObjectValid(oWrong))
  {
   DestroyObject(oWrong);
   SendMessageToPC(oPC,"Inas takes back the packet intended for Kalad Jra'ein.");
  }
}
