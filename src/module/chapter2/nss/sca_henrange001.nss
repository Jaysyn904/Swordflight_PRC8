//Henchman will employ ranged weapons

#include "nw_i0_generic"

void main()
{
 SetAssociateState(NW_ASC_USE_RANGED_WEAPON);
 ClearAllActions();
 ActionEquipMostDamagingRanged();
 //EquipAppropriateWeapons(GetMaster());
}
