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
  int nAlignA=GetAlignmentGoodEvil(oPC);
  int nAlignB=GetAlignmentLawChaos(oPC);


  if (nAlignA==ALIGNMENT_EVIL && nAlignB==ALIGNMENT_NEUTRAL)
   {
    GiveXPToCreature(oPC,(2800/nLevel));
    FloatingTextStringOnCreature("Your studies have provided you valuable knowledge, the equivalent of hard-earned adventuring experience.",oPC);
   }

  else
   {
    GiveXPToCreature(oPC,(280/nLevel));
    FloatingTextStringOnCreature("While sometimes interesting, the information in this book is not too relevant to one of your alignment.",oPC);
   }
 }
}
