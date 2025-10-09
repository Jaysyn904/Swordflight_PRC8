void main()
{
 object oPC=GetPCSpeaker();
 effect eVis=EffectVisualEffect(VFX_IMP_ACID_S);
 effect eHitA=EffectDamage(d4(8));
 effect eHitB=EffectDamage(d4(8),DAMAGE_TYPE_ACID);
 effect ePoison=EffectPoison(POISON_PURPLE_WORM_POISON);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,ePoison,oPC);
 AssignCommand(oPC,SpeakString("Aaarghh!",TALKVOLUME_SHOUT));
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
