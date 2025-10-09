void main()
{
 object oTalu=GetObjectByTag("talu001");
 int nHit=GetCurrentHitPoints(oTalu);
 object oAzg=GetObjectByTag("azghulkar001");
 effect eVis=EffectVisualEffect(VFX_FNF_IMPLOSION);

 AssignCommand(oTalu,SetIsDestroyable(FALSE,FALSE,FALSE));
 SetLocalInt(oTalu,"NORAISE",TRUE);
 SetLocalInt(GetModule(),"TALUDEAD",2);
 AssignCommand(oAzg,ActionCastFakeSpellAtObject(SPELL_IMPLOSION,oTalu));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTalu);
 DelayCommand(1.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHit,DAMAGE_TYPE_MAGICAL),oTalu));
 DelayCommand(1.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHit,DAMAGE_TYPE_DIVINE),oTalu));
}
