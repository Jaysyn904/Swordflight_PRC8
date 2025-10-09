void main()
{
 object oPC=GetPCSpeaker();
 location lSummon=GetLocation(GetNearestObjectByTag("wp_cntrlshow001"));
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummon);
 CreateObject(OBJECT_TYPE_CREATURE,"elemfire006",lSummon,TRUE);
 GiveXPToCreature(oPC,25+d10());
 SetLocalInt(OBJECT_SELF,"SUMMONDONE",TRUE);
}
