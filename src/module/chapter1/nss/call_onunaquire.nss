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
    ExecuteScript("prc_onunaquire", OBJECT_SELF);
    ExecuteScript("x2_mod_def_unaqu", OBJECT_SELF);
}
