//Handles leveling up of henchmen and improvements of their equipment.

#include "s_henchfuncs001"
//#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCLevellingUp();
 //int nPClevel=GetHitDice(oPC);

 LevelUpMyHenchman(oPC);

}
