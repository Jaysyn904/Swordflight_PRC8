void main()
{
 object oZar=GetNearestObjectByTag("zarala001");
 effect eVis=EffectVisualEffect(VFX_IMP_ACID_S);
 effect eHitA=EffectDamage(d4(8));
 effect eHitB=EffectDamage(d4(8),DAMAGE_TYPE_ACID);
 effect ePoison=EffectPoison(POISON_PURPLE_WORM_POISON);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZar);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oZar);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oZar);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,ePoison,oZar);
 //AssignCommand(oZar,SpeakString("Aaarghh!",TALKVOLUME_SHOUT));
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
