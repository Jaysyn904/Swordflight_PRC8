#include "x2_inc_itemprop"

void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oItem;

 if (nDone==TRUE)
  return;

 if (!GetIsPC(oPC))
  return;

 oItem=GetFirstItemInInventory(oPC);
 string sDesc="Bugles can be used to sound pre-arranged signals, allowing for a crude degree of tactical direction amidst the noise and chaos of battle. This instrument can be used to direct henchmen, familiars, summons, etc., in battle. Target a hostile creature to have them attack it, a point on the ground to have them move to it, or a locked/trapped object to have them deal with it to the best of their abilities. To cancel these orders and revert to the standard AI use standard commands such as Attack or Follow.";

 while (GetIsObjectValid(oItem))
  {
   if (GetTag(oItem)=="henchbugle001")
    {
     IPRemoveAllItemProperties(oItem,DURATION_TYPE_PERMANENT);
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyCastSpell(513,IP_CONST_CASTSPELL_NUMUSES_UNLIMITED_USE),oItem);
     //Long Range Activation, no standard IP_CONST_ for this: #513 from iprp_spells.2da
     SetDescription(oItem,sDesc);
    }

   else if (GetTag(oItem)=="gobmap001" || GetTag(oItem)=="gobmap002" || GetTag(oItem)=="sewermap001")
    {
     DestroyObject(oItem);
    }

   oItem=GetNextItemInInventory(oPC);
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
