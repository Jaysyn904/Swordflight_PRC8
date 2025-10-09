// Base on NW_C2_LYWOLF_D
//Polymorphs creature into powerful werewolf

void main()
{
    // Make sure the were creature has a custom on spawn in with the line Custom User On Attacked being
    // commented in.  This becomes the Userdefined script.

    int nUser = GetUserDefinedEventNumber();
    int nChange = GetLocalInt(OBJECT_SELF,"NW_LYCANTHROPE");
    effect eShape = EffectPolymorph(POLYMORPH_TYPE_WEREWOLF); //Use one of the polymorph constants here (WERE_RAT, WERE_WOLF or WERE_CAT)
    effect eVis = EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);

    effect eHaste=SupernaturalEffect(EffectHaste());
    effect eRegen=SupernaturalEffect(EffectRegenerate(1,6.0));
    effect ePower=EffectDamageIncrease(DAMAGE_BONUS_1d4);

    if(nUser == 1005 && nChange == 0)
    {
        DelayCommand(1.0, ApplyEffectToObject(DURATION_TYPE_PERMANENT, eShape, OBJECT_SELF));
        DelayCommand(1.0, ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eVis, GetLocation(OBJECT_SELF)));
        SetLocalInt(OBJECT_SELF, "NW_LYCANTHROPE", 1);

        DelayCommand(1.1, ApplyEffectToObject(DURATION_TYPE_PERMANENT,eHaste,OBJECT_SELF));
        DelayCommand(1.1, ApplyEffectToObject(DURATION_TYPE_PERMANENT,eRegen,OBJECT_SELF));
        DelayCommand(1.1, ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePower,OBJECT_SELF));
        DelayCommand(1.1, AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(3),GetItemInSlot(INVENTORY_SLOT_CWEAPON_B,OBJECT_SELF)));
        DelayCommand(1.1, AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(3),GetItemInSlot(INVENTORY_SLOT_CWEAPON_L,OBJECT_SELF)));
        DelayCommand(1.1, AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(3),GetItemInSlot(INVENTORY_SLOT_CWEAPON_R,OBJECT_SELF)));
    }
}
