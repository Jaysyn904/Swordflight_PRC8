//Altered to use BMC stuff
// This is used to check whether we got removed from the party mid-command
object oOriginalMaster;

// Distance (in meters) that we consider to be "close enough" when moving
float fCloseEnough = 1.5;

// Necessary for DetermineCombatRound
#include "NW_I0_GENERIC"

// Necessary for opening locks and disarming traps
#include "x0_inc_henai"

// Aielund specific
//#include "hench_i0_strings"

//This is my function
int AbleToFight(object oHench)
  {
   if (GetHasEffect(EFFECT_TYPE_CONFUSED, oHench) || GetHasEffect(EFFECT_TYPE_DOMINATED, oHench) ||
     GetHasEffect(EFFECT_TYPE_PETRIFY, oHench) || GetHasEffect(EFFECT_TYPE_PARALYZE, oHench)   ||
     GetHasEffect(EFFECT_TYPE_STUNNED, oHench) || GetHasEffect(EFFECT_TYPE_FRIGHTENED, oHench))
      {
       return FALSE;
      }

    return TRUE;
   }

// Handles command status stuff
int MakeUncommandable();

// Handles whether we're trying to start or in a conversation
int CheckConversation(object oTalker, int nAction);

// Regroups the party so no one misses any dialogue
void RegroupParty();

// Check if the creature is a minion directly or indirectly
int IsMinion(object oMinion);

// Handles attacking
void GroupAttack(object oTarget);
void SingleAttack(object oTarget);
void AttackAI(object oTarget, int nCommand, float fTracker, object oArea);

// Handles moving to creature
void GroupMoveToCreature(object oTarget);
void SingleMoveToCreature(object oTarget);
void TryToMoveToCreature(object oTarget, int nCommand, object oArea);

// Handles moving to a location
void GroupMoveToLocation(location lTarget);
void SingleMoveToLocation(location lTarget);
void TryToMoveToLocation(location lTarget, int nCommand);

// Handles unlocking (or bashing) something
void GroupUnlock(object oTarget);
void SingleUnlock(object oTarget);
void CheckLockStatus(object oTarget, int nCommand, object oArea);

// What if it's trapped?
void GroupDisarm(object oTarget);
void SingleDisarm(object oTarget);
void CheckDisarmStatus(object oTarget, int nCommand, int nDisarmActive, object oArea);

void main()
{
    // This will need to be changed if an item is used instead of a player feat [3 following altered]
    oOriginalMaster = GetItemActivator(); //OBJECT_SELF;

    // Find what we targeted
    object oTarget = GetItemActivatedTarget(); //GetSpellTargetObject();

    // If we have a valid target, use that location, otherwise get the location
    location lTarget = GetLocation(oTarget);
    if (oTarget == OBJECT_INVALID)
    {
        lTarget = GetItemActivatedTargetLocation();//GetSpellTargetLocation();
    }

    // If we're in a conversation, prevent new commands as it might
    // break the dialogue if minions move around.  Regroup party instead.
    if (IsInConversation(oOriginalMaster))
    {
        FloatingTextStringOnCreature("In a conversation, regrouping party.", oOriginalMaster, FALSE);
        RegroupParty();
        return;
    }

    // Targeted on object
    if (GetIsObjectValid(oTarget))
    {
        if (GetObjectType(oTarget) == OBJECT_TYPE_CREATURE)
        {
            // Attack enemies
            if (GetIsEnemy(oTarget, oOriginalMaster))
            {
                GroupAttack(oTarget);
            }
            // Move to friendly/neutral targets
            else
            {
                GroupMoveToCreature(oTarget);
            }
        }
        else if (GetObjectType(oTarget) == OBJECT_TYPE_DOOR)
        {
            // Disarm trapped doors
            if (GetTrapDetectedBy(oTarget, oOriginalMaster))
            {
                GroupDisarm(oTarget);
            }
            // Open locked doors
            else if (GetLocked(oTarget))
            {
                GroupUnlock(oTarget);
            }
            else
            {
                FloatingTextStringOnCreature("That door is not locked or trapped.", oOriginalMaster, FALSE);
            }
        }
        else if (GetObjectType(oTarget) == OBJECT_TYPE_ITEM)
        {
            // Not even sure what could be done with this
            FloatingTextStringOnCreature("No functionality for items currently.", oOriginalMaster, FALSE);
        }
        else if (GetObjectType(oTarget) == OBJECT_TYPE_PLACEABLE)
        {
            // Disarm trapped doors
            if (GetTrapDetectedBy(oTarget, oOriginalMaster))
            {
                GroupDisarm(oTarget);
            }
            // Open locked chests and such
            else if (GetLocked(oTarget))
            {
                GroupUnlock(oTarget);
            }
            else
            {
                FloatingTextStringOnCreature("That object does not appear to be locked or trapped.", oOriginalMaster, FALSE); //"That object is not locked or trapped."
            }
        }
        else if (GetObjectType(oTarget) == OBJECT_TYPE_TRIGGER && GetTrapDetectedBy(oTarget, oOriginalMaster))
        {
            GroupDisarm(oTarget);
        }
    }
    // Targeted on location
    else
    {
        // Move to location
        GroupMoveToLocation(lTarget);
    }
}

int MakeUncommandable()
{
    int nCommand = GetLocalInt(OBJECT_SELF, "bmc_value");
    SetLocalInt(OBJECT_SELF, "bmc_active", 1);

    // This progresses our bmc_value so we know whether the order is current
    // The %10000 prevents it from potentially going out of bounds -- not sure how
    // NWN handles that so let's be safe
    nCommand = (++nCommand)%10000;

    SetLocalInt(OBJECT_SELF, "bmc_value", nCommand);

    return nCommand;
}

// Handles whether we're trying to start or in a conversation
int CheckConversation(object oTalker, int nAction)
{
    return (nAction == ACTION_WAIT || IsInConversation(oTalker));
}

// Regroups the party so no one misses any dialogue
void RegroupParty()
{
    // Going to loop through members of the party
    object oMinion = GetFirstFactionMember(oOriginalMaster, FALSE);
    while (GetIsObjectValid(oMinion))
    {
        // Regroup the party for a nice chat
        if (IsMinion(oMinion) && AbleToFight(oMinion))
        {
            SetLocalInt(oMinion, "bmc_active", 0);

            if (!CheckConversation(oMinion, GetCurrentAction(oMinion)))
            {
                AssignCommand(oMinion, ClearAllActions(TRUE));
                AssignCommand(oMinion, JumpToObject(oOriginalMaster));
            }
        }
        oMinion = GetNextFactionMember(oOriginalMaster, FALSE);
    }
}

// Check if the creature is a minion directly or indirectly
int IsMinion(object oMinion)
{
    return (GetMaster(oMinion) == oOriginalMaster || GetMaster(GetMaster(oMinion)) == oOriginalMaster || GetMaster(GetMaster(GetMaster(oMinion))) == oOriginalMaster);
}

void GroupAttack(object oTarget)
{
    // Going to loop through members of the party
    object oMinion = GetFirstFactionMember(oOriginalMaster, FALSE);
    while (GetIsObjectValid(oMinion))
    {
        // If the party member's master (or master's master for minion summons or
        // even master's master's master) is the PC, issue orders to attack
        if (IsMinion(oMinion) && AbleToFight(oMinion))
        {
            AssignCommand(oMinion, SingleAttack(oTarget));
        }
        oMinion = GetNextFactionMember(oOriginalMaster, FALSE);
    }
}

void SingleAttack(object oTarget)
{
    int nCommand = MakeUncommandable();

    ResetHenchmenState();
    SetAssociateState(NW_ASC_MODE_DEFEND_MASTER, FALSE);
    SetAssociateState(NW_ASC_MODE_STAND_GROUND, FALSE);


    // Aielund specific, cancel peaceful follow mode
    //if (GetLocalInt(OBJECT_SELF,"DoNotAttack"))
    //{
    //    SetLocalInt(OBJECT_SELF,"DoNotAttack",FALSE);
    //    SpeakString(sHenchPeacefulModeCancel);
    //}

    SetLocalObject(OBJECT_SELF, "bmc_attacktarget", oTarget);
    DetermineCombatRound(oTarget);
    DelayCommand(0.5, AttackAI(oTarget, nCommand, 0.0, GetArea(OBJECT_SELF)));
}

void AttackAI(object oTarget, int nCommand, float fTracker, object oArea)
{
    // Has our command value changed?
    if (nCommand != GetLocalInt(OBJECT_SELF, "bmc_value") || !GetLocalInt(OBJECT_SELF, "bmc_active"))
    {
        return;
    }

    int nAction = GetCurrentAction();
    if  (CheckConversation(OBJECT_SELF, nAction) || IsInConversation(oOriginalMaster))
    {
        DeleteLocalObject(OBJECT_SELF, "bmc_attacktarget");
        SetLocalInt(OBJECT_SELF, "bmc_active", 0);
        RegroupParty();
        return;
    }

    if (GetIsDead(oTarget) || !GetIsEnemy(oTarget) || GetArea(oTarget) != oArea || GetIsDead(OBJECT_SELF) ||
      (GetMaster() != oOriginalMaster && GetMaster(GetMaster()) != oOriginalMaster && GetMaster(GetMaster(GetMaster())) != oOriginalMaster))
    {
        DeleteLocalObject(OBJECT_SELF, "bmc_attacktarget");
        SetLocalInt(OBJECT_SELF, "bmc_active", 0);
        return;
    }

    if (nAction == ACTION_ATTACKOBJECT)
    {
        if (fTracker >= 4.0)
        {
            DetermineCombatRound(oTarget);

            if (GetCurrentAction() != ACTION_INVALID)
            {
                DelayCommand(0.5, AttackAI(oTarget, nCommand, 0.0, oArea));
            }
            else
            {
                ActionAttack(oTarget);
                DelayCommand(0.5, AttackAI(oTarget, nCommand, fTracker + 0.5, oArea));
            }
        }
        else if (fTracker >= 2.0)
        {
            DelayCommand(0.5, AttackAI(oTarget, nCommand, fTracker + 0.5, oArea));
        }
        else
        {
            DelayCommand(0.5, AttackAI(oTarget, nCommand, 0.0, oArea));
        }
    }
    else if (nAction == ACTION_INVALID)
    {
        if (fTracker >= 1.5)
        {
            ActionAttack(oTarget);
            DelayCommand(0.5, AttackAI(oTarget, nCommand, fTracker + 0.5, oArea));
        }
        else
        {
            DetermineCombatRound(oTarget);
            DelayCommand(0.5, AttackAI(oTarget, nCommand, fTracker + 0.5, oArea));
        }
    }
    else if (nAction == ACTION_FOLLOW)
    {
            ClearAllActions();
            DetermineCombatRound(oTarget);
            DelayCommand(0.5, AttackAI(oTarget, nCommand, fTracker + 0.5, oArea));
    }
    else
    {
        DelayCommand(0.5, AttackAI(oTarget, nCommand, 0.0, oArea));
    }
}

void GroupMoveToLocation(location lTarget)
{
    // Going to loop through members of the party
    object oMinion = GetFirstFactionMember(oOriginalMaster, FALSE);
    while (GetIsObjectValid(oMinion))
    {
        // If the party member's master (or master's master for minion summons or
        // even master's master's master) is the PC, issue orders to move to the location
        if (IsMinion(oMinion) && AbleToFight(oMinion))
        {
            AssignCommand(oMinion, SingleMoveToLocation(lTarget));
        }
        oMinion = GetNextFactionMember(oOriginalMaster, FALSE);
    }
}

void SingleMoveToLocation(location lTarget)
{
    int nCommand = MakeUncommandable();

    ResetHenchmenState();
    SetAssociateState(NW_ASC_MODE_DEFEND_MASTER, FALSE);
    SetAssociateState(NW_ASC_MODE_STAND_GROUND, FALSE);
    DeleteLocalObject(OBJECT_SELF, "bmc_attacktarget");

    TryToMoveToLocation(lTarget, nCommand);
}

void TryToMoveToLocation(location lTarget, int nCommand)
{
    // Has our command value changed?
    if (nCommand != GetLocalInt(OBJECT_SELF, "bmc_value") || !GetLocalInt(OBJECT_SELF, "bmc_active"))
    {
        return;
    }

    float fDist = GetDistanceBetweenLocations(lTarget, GetLocation(OBJECT_SELF));
    int nAction = GetCurrentAction();
    if  (CheckConversation(OBJECT_SELF, nAction) || IsInConversation(oOriginalMaster))
    {
        SetLocalInt(OBJECT_SELF, "bmc_active", 0);
        RegroupParty();
        return;
    }

    // Are we in another area or dead or fired?
    if (fDist < 0.0  || GetIsDead(OBJECT_SELF) || (GetMaster() != oOriginalMaster && GetMaster(GetMaster()) != oOriginalMaster && GetMaster(GetMaster(GetMaster())) != oOriginalMaster))
    {
        SetLocalInt(OBJECT_SELF, "bmc_active", 0);
        return;
    }

    // Only give the move command if we're too far away and not moving
    if (fDist > fCloseEnough && nAction != ACTION_MOVETOPOINT)
    {
        ClearAllActions();
        ActionMoveToLocation(lTarget, TRUE);
    }

    // Call again until we're there, bmc_value changes, or we time out
    DelayCommand(0.5, TryToMoveToLocation(lTarget, nCommand));
}

void GroupMoveToCreature(object oTarget)
{
    // Going to loop through members of the party
    object oMinion = GetFirstFactionMember(oOriginalMaster, FALSE);
    while (GetIsObjectValid(oMinion))
    {
        // If the party member's master (or master's master for minion summons or
        // even master's master's master) is the PC, issue orders to follow the creature
        if (IsMinion(oMinion) && AbleToFight(oMinion))
        {
            AssignCommand(oMinion, SingleMoveToCreature(oTarget));
        }
        oMinion = GetNextFactionMember(oOriginalMaster, FALSE);
    }
}

void SingleMoveToCreature(object oTarget)
{
    int nCommand = MakeUncommandable();

    ResetHenchmenState();
    SetAssociateState(NW_ASC_MODE_DEFEND_MASTER, FALSE);
    SetAssociateState(NW_ASC_MODE_STAND_GROUND, FALSE);
    DeleteLocalObject(OBJECT_SELF, "bmc_attacktarget");

    TryToMoveToCreature(oTarget, nCommand, GetArea(OBJECT_SELF));
}

void TryToMoveToCreature(object oTarget, int nCommand, object oArea)
{
    // Has our command value changed?
    if (nCommand != GetLocalInt(OBJECT_SELF, "bmc_value") || !GetLocalInt(OBJECT_SELF, "bmc_active"))
    {
        return;
    }

    int nAction = GetCurrentAction();
    if  (CheckConversation(OBJECT_SELF, nAction) || IsInConversation(oOriginalMaster))
    {
        SetLocalInt(OBJECT_SELF, "bmc_active", 0);
        RegroupParty();
        return;
    }

    // Are we in another area or dead or fired?
    if (GetArea(OBJECT_SELF) != oArea || GetIsDead(OBJECT_SELF) ||
      (GetMaster() != oOriginalMaster && GetMaster(GetMaster()) != oOriginalMaster && GetMaster(GetMaster(GetMaster())) != oOriginalMaster))
    {
        SetLocalInt(OBJECT_SELF, "bmc_active", 0);
        return;
    }

    float fDist = GetDistanceBetween(oTarget, OBJECT_SELF);

    // Only give the command if we're too far away and not moving
    if (fDist > fCloseEnough && GetCurrentAction() != ACTION_MOVETOPOINT)
    {
        ClearAllActions();
        ActionMoveToObject(oTarget, TRUE);
    }

    // Call again until bmc_value changes or something else cancels us out
    DelayCommand(0.5, TryToMoveToCreature(oTarget, nCommand, oArea));
}

void GroupUnlock(object oTarget)
{
    // Going to loop through members of the party
    object oMinion = GetFirstFactionMember(oOriginalMaster, FALSE);
    while (GetIsObjectValid(oMinion))
    {
        // If the party member's master is the PC, issue orders to unlock (NOT including summons of minions)
        if (GetMaster(oMinion) == oOriginalMaster)
        {
            if(GetAssociateState(NW_ASC_RETRY_OPEN_LOCKS, oMinion))
            {
                FloatingTextStringOnCreature("Sending " + GetName(oMinion) + " to deal with the lock.", oOriginalMaster, FALSE);
                AssignCommand(oMinion, SingleUnlock(oTarget));
            }
        }
        oMinion = GetNextFactionMember(oOriginalMaster, FALSE);
    }
}

void SingleUnlock(object oTarget)
{
    int nCommand = MakeUncommandable();

    ResetHenchmenState();
    SetAssociateState(NW_ASC_MODE_DEFEND_MASTER, FALSE);
    SetAssociateState(NW_ASC_MODE_STAND_GROUND, FALSE);
    DeleteLocalObject(OBJECT_SELF, "bmc_attacktarget");

    if (!bkAttemptToOpenLock(oTarget))
    {
        FloatingTextStringOnCreature(GetName(OBJECT_SELF) + " cannot deal with the lock.", GetMaster(), FALSE);
        ResetHenchmenState();
        SetLocalInt(OBJECT_SELF, "bmc_active", 0);
        return;
    }

    DelayCommand(0.5, CheckLockStatus(oTarget, nCommand, GetArea(OBJECT_SELF)));
}

void CheckLockStatus(object oTarget, int nCommand, object oArea)
{
    // Has our command value changed?
    if (nCommand != GetLocalInt(OBJECT_SELF, "bmc_value") || !GetLocalInt(OBJECT_SELF, "bmc_active"))
    {
        return;
    }

    int nAction = GetCurrentAction();
    if  (CheckConversation(OBJECT_SELF, nAction) || IsInConversation(oOriginalMaster))
    {
        SetLocalInt(OBJECT_SELF, "bmc_active", 0);
        RegroupParty();
        return;
    }

    // Are we in another area or dead or fired?
    if (GetArea(OBJECT_SELF) != oArea || GetIsDead(OBJECT_SELF) ||
      (GetMaster() != oOriginalMaster && GetMaster(GetMaster()) != oOriginalMaster && GetMaster(GetMaster(GetMaster())) != oOriginalMaster))
    {
        SetLocalInt(OBJECT_SELF, "bmc_active", 0);
        return;
    }

    if (GetLocked(oTarget) && GetCurrentHitPoints(oTarget) > 0)
    {
        if (GetCurrentAction() == ACTION_INVALID)
        {
            ClearAllActions();
            bkAttemptToOpenLock(oTarget);
        }
        DelayCommand(0.5, CheckLockStatus(oTarget, nCommand, oArea));
    }
    else
    {
        ResetHenchmenState();
        SetLocalInt(OBJECT_SELF, "bmc_active", 0);
    }
}

void GroupDisarm(object oTarget)
{
    // Going to loop through members of the party
    object oMinion = GetFirstFactionMember(oOriginalMaster, FALSE);
    while (GetIsObjectValid(oMinion))
    {
        // If the party member's master is the PC, issue orders to disarm (NOT including summons of minions)
        if (GetMaster(oMinion) == oOriginalMaster)
        {
            if(GetAssociateState(NW_ASC_DISARM_TRAPS, oMinion))
            {
                FloatingTextStringOnCreature("Sending " + GetName(oMinion) + " to deal with the trap.", oOriginalMaster, FALSE);
                AssignCommand(oMinion, SingleDisarm(oTarget));
            }
        }
        oMinion = GetNextFactionMember(oOriginalMaster, FALSE);
    }
}

void SingleDisarm(object oTarget)
{
    int nCommand = MakeUncommandable();

    ResetHenchmenState();
    SetAssociateState(NW_ASC_MODE_DEFEND_MASTER, FALSE);
    SetAssociateState(NW_ASC_MODE_STAND_GROUND, FALSE);
    DeleteLocalObject(OBJECT_SELF, "bmc_attacktarget");

    CheckDisarmStatus(oTarget, nCommand, 0, GetArea(OBJECT_SELF));
}

void CheckDisarmStatus(object oTarget, int nCommand, int nDisarmActive, object oArea)
{
    // Has our command value changed?
    if (nCommand != GetLocalInt(OBJECT_SELF, "bmc_value") || !GetLocalInt(OBJECT_SELF, "bmc_active"))
    {
        return;
    }

    int nAction = GetCurrentAction();
    if  (CheckConversation(OBJECT_SELF, nAction) || IsInConversation(oOriginalMaster))
    {
        SetLocalInt(OBJECT_SELF, "bmc_active", 0);
        RegroupParty();
        return;
    }

    // Are we in another area or dead or fired?
    if (GetArea(OBJECT_SELF) != oArea || GetIsDead(OBJECT_SELF) ||
      (GetMaster() != oOriginalMaster && GetMaster(GetMaster()) != oOriginalMaster && GetMaster(GetMaster(GetMaster())) != oOriginalMaster))
    {
        SetLocalInt(OBJECT_SELF, "bmc_active", 0);
        return;
    }

    if (GetTrapDetectedBy(oTarget, OBJECT_SELF))
    {
        if (GetDistanceToObject(oTarget) > 15.0 || !bkGetIsInLineOfSight(oTarget))
        {
            ActionMoveToObject(oTarget, TRUE);
        }
        else
        {
            if (!nDisarmActive)
            {
                ClearAllActions();
                if (!bkAttemptToDisarmTrap(oTarget, TRUE))
                {
                    FloatingTextStringOnCreature(GetName(OBJECT_SELF) + " cannot deal with the trap.", GetMaster(), FALSE);
                    ResetHenchmenState();
                    SetLocalInt(OBJECT_SELF, "bmc_active", 0);
                    return;
                }
                nDisarmActive = 1;
            }
            else if (nAction == ACTION_INVALID && nDisarmActive)
            {
                ClearAllActions();
                bkAttemptToDisarmTrap(oTarget, TRUE);
            }
        }
        DelayCommand(0.1, CheckDisarmStatus(oTarget, nCommand, nDisarmActive, oArea));
    }
    else
    {
        ResetHenchmenState();
        SetLocalInt(OBJECT_SELF, "bmc_active", 0);
    }
}
