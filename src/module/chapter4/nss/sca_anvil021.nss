#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_LEFTHAND,oPC);
 //int nUpgrade=GetLocalInt(OBJECT_SELF,"UPGRADE")+1;
 string sID=GetLocalString(OBJECT_SELF,"ACTIVEITEM");

 //Make sure PC has not altered his equipped item
 if (!GetIsObjectValid(oItem) || sID != GetName(oItem))
  {
   FloatingTextStringOnCreature("Upgrade has failed due to your equipped item being switched out in the middle of the process.",oPC);
   ActionPauseConversation();
  }

 else
  {
   IPSafeAddItemProperty(oItem,ItemPropertyDamageResistance(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGERESIST_5),0.0,X2_IP_ADDPROP_POLICY_KEEP_EXISTING);
   GiveXPToCreature(oPC,80);
   AssignCommand(oPC,ActionPlayAnimation(ANIMATION_FIREFORGET_VICTORY2));
   PlaySound("sim_bonholy");
   location lPC=GetLocation(oPC);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_BREACH),lPC);
   //SetLocalInt(OBJECT_SELF,"UPGRADE",nUpgrade);
  }
}
