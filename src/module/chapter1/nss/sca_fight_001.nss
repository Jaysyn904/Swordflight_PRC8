#include "NW_I0_GENERIC"
void main()
{
    SetLocalInt(OBJECT_SELF,"STARTFIGHT",TRUE);
    SetIsTemporaryEnemy(GetPCSpeaker());
    DetermineCombatRound();
}

