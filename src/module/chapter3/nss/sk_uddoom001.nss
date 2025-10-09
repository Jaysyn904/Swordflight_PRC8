void main()
{
 object oPC=GetFirstPC();
 int nUser=GetUserDefinedEventNumber();
 object oSelf=OBJECT_SELF;
 int nHP=GetCurrentHitPoints();
 object oAltar=GetObjectByTag("pl_doomaltar002");
 int nQuest=GetLocalInt(oAltar,"INACTIVE");
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 effect eHeal=EffectLinkEffects(EffectVisualEffect(VFX_IMP_HARM),EffectHeal(GetMaxHitPoints()-nHP));
 location lJump=GetLocation(GetObjectByTag("wp_doomaltar001"));
 object oNierva=GetObjectByTag("nierva001");
 object oZar=GetObjectByTag("zarala001");


 if (nUser == EVENT_DAMAGED)
  {
   if (!GetIsDead(oSelf) && (nHP < 10) && nQuest==FALSE)
    {
     ClearAllActions();
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSelf);
     JumpToLocation(lJump);
     DelayCommand(0.75,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lJump));
     DelayCommand(1.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oSelf));
     SpeakString("Just as it seems the Doom Knight is about to fall, he is suddenly transported to this altar, and his wounds healed there!");
     AddJournalQuestEntry("j_dark",8,oPC);

     if (GetAssociateType(oNierva)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oNierva))
      AssignCommand(oNierva,SpeakString("That strange altar is the source of the evil spreading out from this place, I can sense it. We must destroy it!"));

     else if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oZar))
      AssignCommand(oZar,SpeakString("That strange altar is the source of the magic spreading out from this place, I think. We should destroy it."));
    }
  }
}
