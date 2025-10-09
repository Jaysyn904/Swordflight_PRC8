void main()
{
 object oPC=GetFirstPC();
 object oMod=GetModule();
 int nDone=GetLocalInt(oMod,"TITHEDONE");
 effect eFail=SupernaturalEffect(EffectSpellFailure(100));
 effect eVis=EffectVisualEffect(VFX_IMP_REDUCE_ABILITY_SCORE);

 if (nDone==3)
  return;

 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eFail,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 FloatingTextStringOnCreature("Your deity has removed your spellcasting powers as punishment for failing to pay your tithe.",oPC);
 SetLocalInt(oMod,"TITHEDONE",2);
 AddJournalQuestEntry("j_tithe",2,oPC);
}
