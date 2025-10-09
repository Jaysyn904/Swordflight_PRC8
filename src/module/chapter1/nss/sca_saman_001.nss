void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 location lJump1=GetLocation(GetObjectByTag("caravanjump001"));
 location lJump2=GetLocation(GetObjectByTag("zarjump001"));
 location lJump3=GetLocation(GetObjectByTag("samanjump001"));
 object oKey=GetItemPossessedBy(oPC,"SSRoom001");
 int nLevel=GetHitDice(oPC);
 int nXP=300/nLevel;
 /*object oNote=GetItemPossessedBy(oPC,"hoodnote001");
 object oBrooch=GetItemPossessedBy(oPC,"brooch001");

 if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_brooch") < 2)
  {
   RemoveJournalQuestEntry("j_brooch",oPC);
  }


 DestroyObject(oNote);
 DestroyObject(oBrooch);*/
 RemoveJournalQuestEntry("j_restitution",oPC);
 DestroyObject(oKey);
 AddJournalQuestEntry("j_opening",2,oPC);
 //AddJournalQuestEntry("j_gaduish",2,oPC);
 SendMessageToPC(oPC,"You have completed your tasks in the Shifing Sands Inn.");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
 CreateItemOnObject("zarbow001",oZar);
 AssignCommand(OBJECT_SELF,JumpToLocation(lJump3));
 AssignCommand(oPC,JumpToLocation(lJump1));
 AssignCommand(oZar,JumpToLocation(lJump2));
}
