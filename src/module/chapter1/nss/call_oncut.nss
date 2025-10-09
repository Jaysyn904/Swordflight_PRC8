/*
OnAcquireItem              prc_onaquire
OnActivateItem             prc_onactivate
OnClientEnter              prc_onenter
OnClientLeave              prc_onleave
OnCutsceneAbort            prc_oncutabort
OnHeartbeat                prc_onheartbeat
OnModuleLoad               prc_onmodload
OnPlayerDeath              prc_ondeath
OnPlayerDying              prc_ondying
OnPlayerEquipItem          prc_equip
OnPlayerLevelUp            prc_levelup
OnPlayerRest               prc_rest
OnPlayerRespawn            prc_onrespawn
OnUnaquireItem             prc_onunaquire
OnPlayerUnequipItem        prc_unequip
OnUserDefined              prc_onuserdef
*/

// Simple Script caller
void main ()
{
    ExecuteScript("prc_oncutabort", OBJECT_SELF);
    ExecuteScript("smd_cutkill_001", OBJECT_SELF);
}
