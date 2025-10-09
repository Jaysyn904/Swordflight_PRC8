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
   IPSafeAddItemProperty(oItem,ItemPropertyWeightReduction(IP_CONST_REDUCEDWEIGHT_80_PERCENT),0.0,X2_IP_ADDPROP_POLICY_KEEP_EXISTING);
   IPSafeAddItemProperty(oItem,ItemPropertyArcaneSpellFailure(IP_CONST_ARCANE_SPELL_FAILURE_MINUS_10_PERCENT),0.0,X2_IP_ADDPROP_POLICY_KEEP_EXISTING);
   IPSafeAddItemProperty(oItem,ItemPropertySkillBonus(SKILL_HIDE,2),0.0,X2_IP_ADDPROP_POLICY_KEEP_EXISTING);
   IPSafeAddItemProperty(oItem,ItemPropertySkillBonus(SKILL_MOVE_SILENTLY,2),0.0,X2_IP_ADDPROP_POLICY_KEEP_EXISTING);
   IPSafeAddItemProperty(oItem,ItemPropertySkillBonus(SKILL_SET_TRAP,1),0.0,X2_IP_ADDPROP_POLICY_KEEP_EXISTING);
   IPSafeAddItemProperty(oItem,ItemPropertySkillBonus(SKILL_PICK_POCKET,1),0.0,X2_IP_ADDPROP_POLICY_KEEP_EXISTING);
   //SetPlotFlag(oItem,TRUE);
   GiveXPToCreature(oPC,120);
   AssignCommand(oPC,ActionPlayAnimation(ANIMATION_FIREFORGET_VICTORY2));
   PlaySound("sim_bonholy");
   location lPC=GetLocation(oPC);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_BREACH),lPC);
   //SetLocalInt(OBJECT_SELF,"UPGRADE",nUpgrade);
  }
}
