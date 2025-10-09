#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetLocalObject(oPC,"CONFIGITEM");
 int nCount=GetLocalInt(oItem,"PDKCOUNT");

 IPSafeAddItemProperty(oItem,ItemPropertyCastSpell(IP_CONST_CASTSPELL_GREATER_RESTORATION_13,IP_CONST_CASTSPELL_NUMUSES_1_USE_PER_DAY),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
 SetLocalInt(oItem,"PDKCASTDONE",TRUE);
 SetLocalInt(oItem,"PDKCOUNT",nCount+1);
}
