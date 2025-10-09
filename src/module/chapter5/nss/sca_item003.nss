void main()
{
 object oPC=GetPCSpeaker();
 object oHeal=GetItemPossessedBy(oPC,"NW_IT_MPOTION012");
 int nStack=GetItemStackSize(oHeal);

 if (oHeal==OBJECT_INVALID)
  {
   SpeakString("Heal Potion required.");
   ActionPauseConversation();
  }

 else
  {
   if (nStack==1)
    DestroyObject(oHeal);

   else
    SetItemStackSize(oHeal,nStack-1);

   AddJournalQuestEntry("j_blkthrone",3,oPC);
   AdjustAlignment(oPC,ALIGNMENT_GOOD,3);
   GiveXPToCreature(oPC,50);
   SetPlotFlag(OBJECT_SELF,TRUE);
   SetImmortal(OBJECT_SELF,FALSE);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }
}
