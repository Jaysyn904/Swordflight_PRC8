void main()
{
 object oPC=GetPCSpeaker();
 int nChange = GetLocalInt(OBJECT_SELF,"NW_LYCANTHROPE");
 effect eShape = EffectPolymorph(POLYMORPH_TYPE_WEREWOLF);
 effect eVis = EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);
 effect eHaste=SupernaturalEffect(EffectHaste());
 effect eRegen=SupernaturalEffect(EffectRegenerate(1,6.0));
 effect ePower=EffectDamageIncrease(DAMAGE_BONUS_1d4);

 DelayCommand(1.0, ApplyEffectToObject(DURATION_TYPE_PERMANENT, eShape, OBJECT_SELF));
 DelayCommand(1.0, ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eVis, GetLocation(OBJECT_SELF)));
 SetLocalInt(OBJECT_SELF, "NW_LYCANTHROPE", 1);
 //Buffs:
 DelayCommand(1.1, ApplyEffectToObject(DURATION_TYPE_PERMANENT,eHaste,OBJECT_SELF));
 DelayCommand(1.1, ApplyEffectToObject(DURATION_TYPE_PERMANENT,eRegen,OBJECT_SELF));
 DelayCommand(1.1, ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePower,OBJECT_SELF));
 DelayCommand(1.1, AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(3),GetItemInSlot(INVENTORY_SLOT_CWEAPON_B,OBJECT_SELF)));
 DelayCommand(1.1, AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(3),GetItemInSlot(INVENTORY_SLOT_CWEAPON_L,OBJECT_SELF)));
 DelayCommand(1.1, AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(3),GetItemInSlot(INVENTORY_SLOT_CWEAPON_R,OBJECT_SELF)));
 SetPlotFlag(OBJECT_SELF,FALSE);
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 SendMessageToPC(oPC,"You have revealed a hidden werewolf.");
 GiveXPToCreature(oPC,100);
}
