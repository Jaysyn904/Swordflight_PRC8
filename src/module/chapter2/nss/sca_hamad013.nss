void main()
{
 object oPC=GetPCSpeaker();
 object oMap=GetItemPossessedBy(oPC,"swampmap001");
 int nXP=GetJournalQuestExperience("j_evilarmy");
 int nLevel=GetHitDice(oPC);

 if (nLevel < 13)
  {
   nXP=nXP*3;
  }

 else if (nLevel < 14)
  {
   nXP=nXP*2;
  }

 if (!GetIsObjectValid(oMap))
  {
   ActionPauseConversation();
   SpeakString("Where is the map?");
  }

 else
  {
   DestroyObject(oMap);
   GiveXPToCreature(oPC,nXP/2);
   SetLocalInt(GetModule(),"SWAMPQUEST",1);
  }
}
