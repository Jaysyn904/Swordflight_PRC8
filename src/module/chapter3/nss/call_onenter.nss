/*
OnAcquireItem : prc_onaquire
OnActivateItem : prc_onactivate
OnClientEnter : prc_onenter
OnClientLeave : prc_onleave
OnCutsceneAbort : prc_oncutabort
OnHeartbeat : prc_onheartbeat
OnModuleLoad : prc_onmodload
OnPlayerDeath : prc_ondeath
OnPlayerDying : prc_ondying
OnPlayerEquipItem : prc_equip
OnPlayerLevelUp : prc_levelup
OnPlayerRest : prc_rest
OnPlayerRespawn : prc_onrespawn
OnUnaquireItem : prc_onunaquire
OnPlayerUnequipItem : prc_unequip
OnUserDefined : prc_onuserdef
*/

#include "s_library001"

// Simple Script caller
void main ()
{
	DelayCommand(5.0f, SetClassToken(OBJECT_SELF));
	
    ExecuteScript("prc_onenter", OBJECT_SELF);
    ExecuteScript("x3_mod_def_enter", OBJECT_SELF);
	
}
