void main()
{
 object oZar=GetObjectByTag("zarala001");
 object oScroll=GetItemPossessedBy(oZar,"NW_IT_SPARSCR112");
 object oWand=GetItemPossessedBy(oZar,"NW_WMGWN002");
 object oSelf=OBJECT_SELF;
 effect eLight = EffectVisualEffect(VFX_DUR_LIGHT_YELLOW_20);

 if (!GetIsObjectValid(oScroll) && !GetIsObjectValid(oWand))
  {
   ActionPauseConversation();
   AssignCommand(oZar,SpeakString("I need a scroll or wand."));
  }

 else
  {
   if (GetIsObjectValid(oScroll))
    {
     DestroyObject(oScroll);
     AssignCommand(oZar,ActionCastSpellAtObject(SPELL_BURNING_HANDS,oSelf,METAMAGIC_NONE,TRUE));
    }

   else if (GetIsObjectValid(oWand))
    {
     SetItemCharges(oWand,GetItemCharges(oWand)-1);
     AssignCommand(oZar,ActionCastSpellAtObject(SPELL_FIREBALL,oSelf,METAMAGIC_NONE,TRUE));
    }

   PlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eLight,oSelf);
   PlaySound("al_cv_firetorch2");
   //DelayCommand(0.5,RecomputeStaticLighting(GetArea(oSelf)));
   //SpeakString("The brazier bursts into flames. Before settling down into a normal fire, the flames first take the form of the following numbers, one after the other: 3 1 2 3 2 3.");
   //AddJournalQuestEntry("j_zektrap",2,oPC);
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }
}
