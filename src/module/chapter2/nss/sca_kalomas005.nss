void main()
{
 object oSnaj=GetObjectByTag("snajagh001");
 int nHit=GetCurrentHitPoints(oSnaj);
 object oAzg=GetObjectByTag("azghulkar001");
 effect eVis=EffectVisualEffect(VFX_FNF_IMPLOSION);

 AssignCommand(oSnaj,SetIsDestroyable(FALSE,FALSE,FALSE));
 SetLocalInt(oSnaj,"NORAISE",TRUE);
 SetLocalInt(GetModule(),"SNAJAGHDEAD",2);
 AssignCommand(oAzg,ActionCastFakeSpellAtObject(SPELL_IMPLOSION,oSnaj));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSnaj);
 DelayCommand(1.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHit,DAMAGE_TYPE_MAGICAL),oSnaj));
 DelayCommand(1.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHit,DAMAGE_TYPE_DIVINE),oSnaj));
}
