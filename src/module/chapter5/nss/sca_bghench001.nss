void main()
{
 object oSelf=OBJECT_SELF;
 object oTarget=GetLocalObject(oSelf,"Henchman_Spell_Target");

 //ActionCastSpellAtObject(SPELLABILITY_BG_BULLS_STRENGTH,oTarget);
 ActionUseFeat(FEAT_BULLS_STRENGTH,oTarget);
}
