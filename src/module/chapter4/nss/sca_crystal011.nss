void main()
{
 object oPC=GetPCSpeaker();
 int nSpCraft=GetSkillRank(SKILL_SPELLCRAFT,oPC);
 int nXP=75+nSpCraft+d10(2);
 object oZar=GetObjectByTag("zarala001");
 effect eVis=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
 effect eHitA=EffectDamage(d6(1),DAMAGE_TYPE_ACID);
 effect eHitB=EffectDamage(d6(1),DAMAGE_TYPE_COLD);
 effect eHitC=EffectDamage(d6(1),DAMAGE_TYPE_ELECTRICAL);
 effect eHitD=EffectDamage(d6(1),DAMAGE_TYPE_FIRE);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitC,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitD,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZar);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oZar);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oZar);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitC,oZar);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitD,oZar);
 PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);
 PlayVoiceChat(VOICE_CHAT_PAIN1,oZar);
 GiveXPToCreature(oPC,nXP);
 CreateItemOnObject("crystalmagic002",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
