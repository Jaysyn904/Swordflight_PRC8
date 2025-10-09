void main()
{
 object oPC=GetPCSpeaker();
 effect eVisA=EffectVisualEffect(VFX_IMP_HOLY_AID);
 effect eVisB=EffectVisualEffect(VFX_FNF_LOS_NORMAL_20);
 int nLevel=GetHitDice(oPC);
 int nBonus=(8000/nLevel)+d100();
 int nReward=(nLevel*1000)+nBonus;

 GiveXPToCreature(oPC,nReward);
 FloatingTextStringOnCreature("You have been infused with knowledge and power, the equivalent of much adventuring experience.",oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oPC);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisB,GetLocation(OBJECT_SELF));
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
