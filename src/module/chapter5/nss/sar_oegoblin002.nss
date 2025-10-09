#include "x2_inc_itemprop"

/*void ApplyProperties(object oAxe)
 {
  IPSafeAddItemProperty(oAxe,ItemPropertyEnhancementBonus(5));
  IPSafeAddItemProperty(oAxe,ItemPropertyMassiveCritical(IP_CONST_DAMAGEBONUS_1d8));
  IPSafeAddItemProperty(oAxe,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_SONIC,IP_CONST_DAMAGEBONUS_1d8));
  IPSafeAddItemProperty(oAxe,ItemPropertyDamageBonusVsRace(IP_CONST_RACIALTYPE_GIANT,DAMAGE_TYPE_MAGICAL,IP_CONST_DAMAGEBONUS_1d4));
  IPSafeAddItemProperty(oAxe,ItemPropertyDamageBonusVsRace(IP_CONST_RACIALTYPE_HUMANOID_ORC,DAMAGE_TYPE_MAGICAL,IP_CONST_DAMAGEBONUS_1d4));
  IPSafeAddItemProperty(oAxe,ItemPropertyDamageBonusVsRace(IP_CONST_RACIALTYPE_HUMANOID_GOBLINOID,DAMAGE_TYPE_MAGICAL,IP_CONST_DAMAGEBONUS_1d4));
 }*/

void main()
{
 object oPC=GetEnteringObject();
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 object oArea=OBJECT_SELF;
 int nDone=GetLocalInt(oArea,"ONCEDONE");
 //object oAxeA=GetItemInSlot(INVENTORY_SLOT_ARMS,oPC);
 //object oAxeB=GetFirstItemInInventory(oPC);

 if (!GetIsPC(oPC))
  return;

 if (fQuest < 1.6)
   SetLocalFloat(GetModule(),"MAINQUEST",1.8);

 /*//Not working reliably for unclear reasons, so using a different method
 if (nDone==FALSE)
  {
   if (GetTag(oAxeA)=="darazaxedb005")
    ApplyProperties(oAxeA);

   else
    {
     while (oAxeB != OBJECT_INVALID)
      {
       if (GetTag(oAxeB)=="darazaxedb005")
        ApplyProperties(oAxeB);

       object oAxeB=GetNextItemInInventory(oPC);
      }
    }

   SetLocalInt(oArea,"ONCEDONE",TRUE);
  }*/
}
