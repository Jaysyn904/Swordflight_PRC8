//Special War Horror starting properties
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND);
 effect eInvis=EffectInvisibility(INVISIBILITY_TYPE_NORMAL);
 effect eVis = EffectVisualEffect(VFX_DUR_INVISIBILITY);
 effect eDur = EffectVisualEffect(VFX_DUR_CESSATE_POSITIVE);
 effect eCover = EffectConcealment(50);
 effect eLink = EffectLinkEffects(eDur, eCover);
 eLink = EffectLinkEffects(eLink, eVis);
 int nRndA=Random(5)+1;
 int nRndB=Random(9)+1;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyEnhancementBonus(nRndA),oItem);

   switch (nRndB)
    {
     case 1:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ACID,IP_CONST_DAMAGEBONUS_1d4),oItem);
     break;

     case 2:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_COLD,IP_CONST_DAMAGEBONUS_1d4),oItem);
     break;

     case 3:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEBONUS_1d4),oItem);
     break;

     case 4:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ACID,IP_CONST_DAMAGEBONUS_1d6),oItem);
     break;

     case 5:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_COLD,IP_CONST_DAMAGEBONUS_1d6),oItem);
     break;

     case 6:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEBONUS_1d6),oItem);
     break;

     case 7:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ACID,IP_CONST_DAMAGEBONUS_2d4),oItem);
     break;

     case 8:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_COLD,IP_CONST_DAMAGEBONUS_2d4),oItem);
     break;

     case 9:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEBONUS_2d4),oItem);
     break;
    }

   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eInvis,OBJECT_SELF);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eLink,OBJECT_SELF);
  }
}
