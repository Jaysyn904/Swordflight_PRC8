#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 //int nUpgrade=GetLocalInt(OBJECT_SELF,"UPGRADE")+1;
 string sID=GetLocalString(OBJECT_SELF,"ACTIVEITEM");
 string sName=GetName(oItem);
 int nLength=GetStringLength(sName)-2;
 string sNameB=GetStringLeft(sName,nLength)+"+5";

 //Make sure PC has not altered his equipped weapon
 if (!GetIsObjectValid(oItem) || sID != GetName(oItem))
  {
   FloatingTextStringOnCreature("Upgrade has failed due to your equipped weapon being switched out in the middle of the process.",oPC);
   ActionPauseConversation();
  }

 else
  {
   IPSafeAddItemProperty(oItem,ItemPropertyEnhancementBonus(5),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   GiveXPToCreature(oPC,120);
   AssignCommand(oPC,ActionPlayAnimation(ANIMATION_FIREFORGET_VICTORY2));
   PlaySound("sim_bonholy");
   location lPC=GetLocation(oPC);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_BREACH),lPC);
   //SetLocalInt(OBJECT_SELF,"UPGRADE",nUpgrade);

   //Change name of weapon including numerical bonus
   if (GetStringRight(sName,2)=="+1" || GetStringRight(sName,2)=="+2" || GetStringRight(sName,2)=="+3" || GetStringRight(sName,2)=="+4")
    {
     SetName(oItem,sNameB);
     SetCustomToken(402,sNameB);
     SetLocalString(OBJECT_SELF,"ACTIVEITEM",sNameB);
    }
  }
}
