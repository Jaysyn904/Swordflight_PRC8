//Henchman will employ melee weapons.

#include "nw_i0_generic"

void main()
{
 SetAssociateState(NW_ASC_USE_RANGED_WEAPON, FALSE);
 ClearAllActions();
 ActionEquipMostDamagingMelee();
 //EquipAppropriateWeapons(GetMaster());
}
