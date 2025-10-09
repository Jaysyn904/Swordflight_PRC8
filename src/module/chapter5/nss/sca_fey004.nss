void main()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"dryadhead001");
 int nXP=GetJournalQuestExperience("j_fey");
 object oFey=GetObjectByTag("pl_feycontrol001");

 if (!GetIsObjectValid(oHead))
  {
   ActionPauseConversation();
   SpeakString("Where is the head?");
  }

 else
  {
   DestroyObject(oHead);
   AdjustReputation(oPC,oFey,100);
   SetLocalInt(OBJECT_SELF,"DISCOUNT",1);
   CreateItemOnObject("toughamulet005",oPC);
   CreateItemOnObject("x2_it_mcloak008",oPC);
   GiveXPToCreature(oPC,nXP+150);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }
}
