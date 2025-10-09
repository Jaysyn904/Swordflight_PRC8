#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetLocalObject(oPC,"CONFIGITEM");
 object oWeapon=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 string sID=GetLocalString(OBJECT_SELF,"ACTIVEITEM");
 string sNameA=GetName(oWeapon);
 string sNameB=GetStringLeft(sNameA,GetStringLength(sNameA)-2);
 string sNameC=GetStringRight(sNameA,2);

 //Make sure PC has not altered his equipped weapon
 if (!GetIsObjectValid(oWeapon) || sID != sNameA)
  {
   FloatingTextStringOnCreature("Upgrade has failed due to your equipped weapon being switched out in the middle of the process.",oPC);
   ActionPauseConversation();
  }

 else
  {
   IPSafeAddItemProperty(oWeapon,ItemPropertyEnhancementBonus(3),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   GiveXPToCreature(oPC,50);
   AssignCommand(oPC,ActionPlayAnimation(ANIMATION_FIREFORGET_VICTORY2));
   //PlaySound("sim_bonholy");
   location lPC=GetLocation(oPC);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_MAGBLUE),lPC);
   DestroyObject(oItem);
   RemoveJournalQuestEntry("j_enhance",oPC);

   if (sNameC=="+2")
    SetName(oWeapon,sNameB+"+3");
  }
}
