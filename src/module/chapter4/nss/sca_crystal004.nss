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
 SetLocalInt(GetModule(),"BASERSPWNLIMIT",nLimit+2);
 SetLocalInt(GetModule(),"BASERSPWNPEN",nPenalty-2);
 SendMessageToPC(oPC,"You use the crystal's power.");
 GiveXPToCreature(oPC,150+nSpCraft+d10(2));
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
