//1 hour=360.0
void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 int nSpCraft=GetSkillRank(SKILL_SPELLCRAFT,oPC);
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);
 int nLimit=GetLocalInt(GetModule(),"BASERSPWNLIMIT");
 int nPenalty=GetLocalInt(GetModule(),"BASERSPWNPEN");

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZar);
 SetLocalInt(GetModule(),"BASERSPWNLIMIT",nLimit+1);
 SetLocalInt(GetModule(),"BASERSPWNPEN",nPenalty-1);
 SendMessageToPC(oPC,"The crystal's power is used.");
 GiveXPToCreature(oPC,75+nSpCraft+d10(2));
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
