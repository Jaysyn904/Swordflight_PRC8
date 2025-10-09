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

  GiveXPToCreature(oPC,(2500/nLevel)); //2400 /2200
  FloatingTextStringOnCreature("Your studies have provided you valuable knowledge, the equivalent of hard-earned adventuring experience.",oPC);
 }
}
