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
  oPC=GetItemActivator();
  oItem=GetItemActivated();
  //int nLevel=GetHitDice(oPC);
  string sID=GetResRef(oItem);
  int nLore=GetSkillRank(SKILL_LORE,oPC);
  int nUmd=GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC);
  int nXP=200;
  int nBonus=(nLore*5)+(nUmd*2)+d100();

  if (GetHasFeat(FEAT_HARDINESS_VERSUS_ENCHANTMENTS,oPC) && sID=="xparcbook010")
   {
    nXP=(nXP*12)+d100();
   }

  else if (GetHasFeat(FEAT_STONECUNNING,oPC) && sID=="xparcbook011")
   {
    nXP=(nXP*12)+d100();
   }

  GiveXPToCreature(oPC,nXP+nBonus);
  FloatingTextStringOnCreature("You read the book, which increases your knowledge and power, much as hard-earned experience would.",oPC);
 }
}
