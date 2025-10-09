void main()
{
 object oSelf=OBJECT_SELF;
 object oTarget=GetLocalObject(oSelf,"Henchman_Spell_Target");

 //ActionUseFeat(FEAT_PRESTIGE_INVISIBILITY_1,oTarget);
 DecrementRemainingFeatUses(oSelf,FEAT_PRESTIGE_INVISIBILITY_1);
 ActionCastSpellAtObject(SPELL_INVISIBILITY,oTarget,METAMAGIC_ANY,TRUE);
}
