#include "x2_inc_itemprop"
void main()
{
 object oPC=GetPCSpeaker();
 object oHenchB=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,1);
 object oHenchC=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,2);
 object oHenchD=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,3);
 object oWeaponA=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 object oWeaponB=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oHenchB);
 object oWeaponC=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oHenchC);
 object oWeaponD=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oHenchD);
 itemproperty EvD=ItemPropertyEnhancementBonusVsRace(IP_CONST_RACIALTYPE_DRAGON,6);
 itemproperty AvD=ItemPropertyAttackBonusVsRace(IP_CONST_RACIALTYPE_DRAGON,6);
 itemproperty DvD=ItemPropertyDamageBonusVsRace(IP_CONST_RACIALTYPE_DRAGON,IP_CONST_DAMAGETYPE_SONIC,IP_CONST_DAMAGEBONUS_10);
 effect eVis=EffectVisualEffect(VFX_IMP_SUPER_HEROISM);

 if (oWeaponA==OBJECT_INVALID)
  oWeaponA=GetItemInSlot(INVENTORY_SLOT_ARMS);

 int nTypeA=GetBaseItemType(oWeaponA);
 int nTypeB=GetBaseItemType(oWeaponB);
 int nTypeC=GetBaseItemType(oWeaponC);
 int nTypeD=GetBaseItemType(oWeaponD);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 GiveXPToCreature(oPC,50);

 //PC Weapon
 if (nTypeA==BASE_ITEM_GLOVES)
  {
   IPSafeAddItemProperty(oWeaponA,DvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
  }

 else if (nTypeA==BASE_ITEM_LONGBOW || nTypeA==BASE_ITEM_SHORTBOW)
  {
   IPSafeAddItemProperty(oWeaponA,AvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(GetItemInSlot(INVENTORY_SLOT_ARROWS,oPC),DvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
  }

 else if (nTypeA==BASE_ITEM_HEAVYCROSSBOW || nTypeA==BASE_ITEM_LIGHTCROSSBOW)
  {
   IPSafeAddItemProperty(oWeaponA,AvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(GetItemInSlot(INVENTORY_SLOT_BOLTS,oPC),DvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
  }

 else if (nTypeA==BASE_ITEM_SLING)
  {
   IPSafeAddItemProperty(oWeaponA,AvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(GetItemInSlot(INVENTORY_SLOT_BULLETS,oPC),DvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
  }

 else
  {
   IPSafeAddItemProperty(oWeaponA,EvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
  }

 //Henchman 1
 if (nTypeB==BASE_ITEM_LONGBOW || nTypeB==BASE_ITEM_SHORTBOW)
  {
   IPSafeAddItemProperty(oWeaponB,AvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(GetItemInSlot(INVENTORY_SLOT_ARROWS,oHenchB),DvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
  }

 else if (nTypeB==BASE_ITEM_HEAVYCROSSBOW || nTypeB==BASE_ITEM_LIGHTCROSSBOW)
  {
   IPSafeAddItemProperty(oWeaponB,AvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(GetItemInSlot(INVENTORY_SLOT_BOLTS,oHenchB),DvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
  }

 else if (nTypeB==BASE_ITEM_SLING)
  {
   IPSafeAddItemProperty(oWeaponB,AvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(GetItemInSlot(INVENTORY_SLOT_BULLETS,oHenchB),DvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
  }

 else
  {
   IPSafeAddItemProperty(oWeaponB,EvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
  }

 //Henchman 2
 if (nTypeC==BASE_ITEM_LONGBOW || nTypeC==BASE_ITEM_SHORTBOW)
  {
   IPSafeAddItemProperty(oWeaponC,AvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(GetItemInSlot(INVENTORY_SLOT_ARROWS,oHenchC),DvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
  }

 else if (nTypeC==BASE_ITEM_HEAVYCROSSBOW || nTypeC==BASE_ITEM_LIGHTCROSSBOW)
  {
   IPSafeAddItemProperty(oWeaponC,AvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(GetItemInSlot(INVENTORY_SLOT_BOLTS,oHenchC),DvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
  }

 else if (nTypeC==BASE_ITEM_SLING)
  {
   IPSafeAddItemProperty(oWeaponC,AvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(GetItemInSlot(INVENTORY_SLOT_BULLETS,oHenchC),DvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
  }

 else
  {
   IPSafeAddItemProperty(oWeaponC,EvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
  }

 //Henchman 3
 if (nTypeD==BASE_ITEM_LONGBOW || nTypeD==BASE_ITEM_SHORTBOW)
  {
   IPSafeAddItemProperty(oWeaponD,AvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(GetItemInSlot(INVENTORY_SLOT_ARROWS,oHenchD),DvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
  }

 else if (nTypeD==BASE_ITEM_HEAVYCROSSBOW || nTypeD==BASE_ITEM_LIGHTCROSSBOW)
  {
   IPSafeAddItemProperty(oWeaponD,AvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(GetItemInSlot(INVENTORY_SLOT_BOLTS,oHenchD),DvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
  }

 else if (nTypeD==BASE_ITEM_SLING)
  {
   IPSafeAddItemProperty(oWeaponD,AvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(GetItemInSlot(INVENTORY_SLOT_BULLETS,oHenchD),DvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
  }

 else
  {
   IPSafeAddItemProperty(oWeaponD,EvD,8640.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
  }

 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
