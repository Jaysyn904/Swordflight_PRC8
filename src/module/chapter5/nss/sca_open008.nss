void main()
{
 object oPC=GetPCSpeaker();
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 string sTag=GetLocalString(OBJECT_SELF,"MYITEM");
 object oItem=GetItemPossessedBy(oPC,sTag);
 string sID=GetTag(OBJECT_SELF);
 int nQuestA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_nathkar");
 int nQuestB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_blkthrone");
 int nQuestC=GetLocalInt(GetModule(),"NATHKAR");

 if (!GetIsObjectValid(oItem))
  {
   ActionPauseConversation();
   SpeakString("You seem to have misplaced the key.");
  }

 else
  {
   SetLocked(OBJECT_SELF,FALSE);
   DelayCommand(0.5,PlaySound("gui_picklockopen"));
   DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF));
   DestroyObject(oItem);
   SendMessageToPC(oPC,"The door has been unlocked and the key expended.");
   GiveXPToCreature(oPC,nXP);
   //ActionOpenDoor(OBJECT_SELF);

   if (sID=="dr_orcus048")
    {
     SetLocalInt(GetModule(),"BLKTHRONE",2);


     if (nQuestC==2)
      SetLocalInt(GetModule(),"NATHKAR",5);

     else
      SetLocalInt(GetModule(),"NATHKAR",4);

     AddJournalQuestEntry("j_nathkar",4,oPC);

     if (nQuestB > 0)
      AddJournalQuestEntry("j_blkthrone",2,oPC);
     }

   else if (sID=="dr_orcus075")
    {
     SetLocalInt(GetModule(),"NATHKAR",3);

     if (nQuestA > 1)
      AddJournalQuestEntry("j_nathkar",3,oPC);
    }
  }
}
