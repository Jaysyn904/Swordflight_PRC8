//Script gives experience upon reading of book.
//Lower level players get more XP.

#include "x2_inc_switches"

void main()
{
 int nEvent =GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;

 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
 {
  oPC   = GetItemActivator();
  oItem = GetItemActivated();
  int nLevel=GetHitDice(oPC);
  int nClassA=GetLevelByClass(CLASS_TYPE_ROGUE,oPC);
  int nClassB=GetLevelByClass(CLASS_TYPE_ASSASSIN,oPC);
  int nClassC=GetLevelByClass(CLASS_TYPE_SHADOWDANCER,oPC);
  int nClassD=GetLevelByClass(CLASS_TYPE_BARD,oPC);

  if (nClassA+nClassB+nClassC+nClassD >= 1)
   {
    GiveXPToCreature(oPC,(4000/nLevel)); //2600
    FloatingTextStringOnCreature("Your studies have provided you valuable knowledge, the equivalent of hard-earned adventuring experience.",oPC);
   }

  else
   {
    GiveXPToCreature(oPC,(400/nLevel)); //260
    FloatingTextStringOnCreature("While sometimes interesting, most of the information in this book is not really that relevant to an adventurer of your class.",oPC);
   }
 }
}
