#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 int nUpgrade=GetLocalInt(OBJECT_SELF,"UPGRADE")+1;
 string sName=GetName(oItem);
 int nLength=GetStringLength(sName)-2;
 string sNameB=GetStringLeft(sName,nLength)+"+2";
 string sID=GetLocalString(OBJECT_SELF,"ACTIVEITEM");

 //Make sure PC has not altered his equipped weapon
 if (!GetIsObjectValid(oItem) || sID != GetName(oItem))
  {
   FloatingTextStringOnCreature("Upgrade has failed due to your equipped weapon being switched out in the middle of the process.",oPC);
   ActionPauseConversation();
  }

 else
  {
   IPSafeAddItemProperty(oItem,ItemPropertyEnhancementBonus(2),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   GiveXPToCreature(oPC,60);
   AssignCommand(oPC,ActionPlayAnimation(ANIMATION_FIREFORGET_VICTORY2));
   PlaySound("sim_bonholy");
   location lPC=GetLocation(oPC);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_BREACH),lPC);
   SetLocalInt(OBJECT_SELF,"UPGRADE",nUpgrade);

  //Change name of weapon that includes "+1" to "+2", unless it is a Velaran weapon
   if (GetStringRight(sName,2)=="+1" && GetStringLeft(sName,3) != "vel")
    {
     SetName(oItem,sNameB);
     SetCustomToken(202,sNameB);
     SetLocalString(OBJECT_SELF,"ACTIVEITEM",sNameB);
    }
  }
}
