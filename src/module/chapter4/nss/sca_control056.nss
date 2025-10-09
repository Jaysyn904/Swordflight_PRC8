void main()
{
 object oTarget=GetPCSpeaker();
 effect eBeam=EffectBeam(VFX_BEAM_LIGHTNING,OBJECT_SELF,BODY_NODE_CHEST);
 effect eHit=EffectDamage(d6(4),DAMAGE_TYPE_ELECTRICAL);
 int nXP=25+d6();

 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oTarget,2.0);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oTarget);
 GiveXPToCreature(oTarget,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
