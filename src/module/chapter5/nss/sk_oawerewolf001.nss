//Polymorphs creature into a powerful werewolf
//Replaces "x2_def_attacked" - Place in "On Physical Attacked" event

void main()
{
    //--------------------------------------------------------------------------
    // GZ: 2003-10-16
    // Make Plot Creatures Ignore Attacks
    //--------------------------------------------------------------------------
    if (GetPlotFlag(OBJECT_SELF))
    {
        return;
    }

    int nChange = GetLocalInt(OBJECT_SELF,"NW_LYCANTHROPE");
    effect eShape = EffectPolymorph(POLYMORPH_TYPE_WEREWOLF); //Use one of the polymorph constants here (WERE_RAT, WERE_WOLF or WERE_CAT)
    effect eVis = EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);

    effect eHaste=SupernaturalEffect(EffectHaste());
    effect eRegen=SupernaturalEffect(EffectRegenerate(1,6.0));
    effect ePower=EffectDamageIncrease(DAMAGE_BONUS_1d4);

    if (nChange == 0)
     {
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
     }

    //--------------------------------------------------------------------------
    // Execute old NWN default AI code
    //--------------------------------------------------------------------------

    ExecuteScript("nw_c2_default5", OBJECT_SELF);
}
