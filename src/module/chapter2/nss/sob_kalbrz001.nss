void main()
{
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");
 object oSelf=OBJECT_SELF;
 effect eLight = EffectVisualEffect(VFX_DUR_LIGHT_YELLOW_20);
 int nSpell=GetLastSpell();
 object oPC=GetLastSpellCaster();
 int nXP=0;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");

 if (nQuest < 4)
  return;

 if (nDone==TRUE)
  return;

 if (GetIsPC(oPC))
  {
   nXP=75;
  }

 if (nSpell==SPELL_BURNING_HANDS || nSpell==SPELL_COMBUST || nSpell==SPELL_FLAME_LASH || nSpell==SPELL_FIREBALL
      || nSpell==SPELL_FLAME_ARROW || nSpell==SPELL_FLAME_STRIKE || nSpell==SPELL_FIREBRAND || nSpell==SPELL_FIRE_STORM
      || nSpell==SPELL_INCENDIARY_CLOUD || nSpell==SPELL_INFERNO || nSpell==SPELL_FLAME_WEAPON || nSpell==SPELL_CONTINUAL_FLAME
      || nSpell==SPELL_DARKFIRE)
  {
   PlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   //DelayCommand(0.5,RecomputeStaticLighting(GetArea(oSelf)));
   ApplyEffectToObject(DURATION_TYPE_PERMANENT, eLight, oSelf);
   PlaySound("al_cv_firetorch2");
   SpeakString("The brazier bursts into flames. Before settling down into a normal fire, the flames first take the form of the following numbers, one after the other: 3 1 2 3 2 3.");
   AddJournalQuestEntry("j_zektrap",2,oPC);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }

 else
  {
   SpeakString("This spell seems to have no effect on the chest. Perhaps you should try something else.");
  }
}
