#include "x2_inc_craft"

//8640.0=24 hrs.
void main()
{
 object oPC=GetEnteringObject();
 object oAsn=GetObjectByTag("zarqasn001");
 object oKama=GetItemPossessedBy(oAsn,"NW_WSPKA001");
 object oArmor=GetItemPossessedBy(oAsn,"monkgarb001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return;

 if (!GetIsPC(oPC))
  return;

 int nLevel=GetHitDice(oPC);

 if (nLevel < 7)
  {
   IPSafeAddItemProperty(oKama,ItemPropertyEnhancementBonus(1),4140.0); //8280.0
  }

 else if (nLevel < 10)
  {
   IPSafeAddItemProperty(oKama,ItemPropertyEnhancementBonus(1),4140.0);
   IPSafeAddItemProperty(oKama,ItemPropertyOnHitCastSpell(124,10),TurnsToSeconds(20),X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   IPSafeAddItemProperty(oKama,ItemPropertyVisualEffect(ITEM_VISUAL_FIRE),TurnsToSeconds(20),X2_IP_ADDPROP_POLICY_REPLACE_EXISTING,FALSE,TRUE);
  }

 else
  {
   IPSafeAddItemProperty(oKama,ItemPropertyEnhancementBonus(3),4140.0);
   IPSafeAddItemProperty(oKama,ItemPropertyOnHitCastSpell(124,10),TurnsToSeconds(20),X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   IPSafeAddItemProperty(oKama,ItemPropertyVisualEffect(ITEM_VISUAL_FIRE),TurnsToSeconds(20),X2_IP_ADDPROP_POLICY_REPLACE_EXISTING,FALSE,TRUE);
   IPSafeAddItemProperty(oArmor,ItemPropertyACBonus(2),8640.0);
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
