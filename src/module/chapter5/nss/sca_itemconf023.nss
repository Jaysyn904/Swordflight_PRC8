#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetLocalObject(oPC,"CONFIGITEM");
 int nCount=GetLocalInt(oItem,"PDKCOUNT");

 IPSafeAddItemProperty(oItem,ItemPropertyAbilityBonus(IP_CONST_ABILITY_INT,4),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
 SetLocalInt(oItem,"PDKINTDONE",TRUE);
 SetLocalInt(oItem,"PDKCOUNT",nCount+1);
}
