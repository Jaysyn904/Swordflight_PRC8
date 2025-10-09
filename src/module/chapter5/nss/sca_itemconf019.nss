#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetLocalObject(oPC,"CONFIGITEM");
 int nCount=GetLocalInt(oItem,"PDKCOUNT");

 IPSafeAddItemProperty(oItem,ItemPropertyBonusSavingThrowVsX(IP_CONST_SAVEVS_UNIVERSAL,4),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
 SetLocalInt(oItem,"PDKSAVEDONE",TRUE);
 SetLocalInt(oItem,"PDKCOUNT",nCount+1);
}
