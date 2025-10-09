#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 //int nUpgrade=GetLocalInt(OBJECT_SELF,"UPGRADE")+1;
 int nBase=GetBaseItemType(oItem);
 int nCritbonus=IP_CONST_DAMAGEBONUS_1d8;
 string sID=GetLocalString(OBJECT_SELF,"ACTIVEITEM");

 /*/Make Critical Bonus proportional to Base Damage
 if (nBase==BASE_ITEM_LIGHTHAMMER)
  {
   nCritbonus=IP_CONST_DAMAGEBONUS_1d6;
  }

 else if (nBase==BASE_ITEM_LIGHTMACE)
  {
   nCritbonus=IP_CONST_DAMAGEBONUS_1d8;
  }

 else if (nBase==BASE_ITEM_HEAVYFLAIL)
  {
   nCritbonus=IP_CONST_DAMAGEBONUS_2d6;
  }

 else
  {
   nCritbonus=IP_CONST_DAMAGEBONUS_1d10;
  }*/

 //Make sure PC has not altered his equipped weapon
 if (!GetIsObjectValid(oItem) || sID != GetName(oItem))
  {
   FloatingTextStringOnCreature("Upgrade has failed due to your equipped weapon being switched out in the middle of the process.",oPC);
   ActionPauseConversation();
  }

 else
  {
   IPSafeAddItemProperty(oItem,ItemPropertyMassiveCritical(nCritbonus),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   GiveXPToCreature(oPC,120);
   AssignCommand(oPC,ActionPlayAnimation(ANIMATION_FIREFORGET_VICTORY2));
   PlaySound("sim_bonholy");
   location lPC=GetLocation(oPC);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_BREACH),lPC);
   //SetLocalInt(OBJECT_SELF,"UPGRADE",nUpgrade);
  }
}
