void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 effect eSpell=ExtraordinaryEffect(EffectSpellFailure(100));
 int nLevel=GetHitDice(oPC);

 if (!GetIsPC(oPC))
  return;

 SetLocalInt(oSelf,"PCHERE",TRUE);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSpell,oPC);
}
