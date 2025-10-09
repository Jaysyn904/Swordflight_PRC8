//:: Check if PC is an arcane spellcaster, bards included.
//:: Updated for PRC classes 20220927

#include "prc_inc_castlvl"

int StartingConditional()
{
    object oPC = GetPCSpeaker();

    if (GetIsArcaneClass(GetClassByPosition(1, oPC))) return TRUE;
    if (GetIsArcaneClass(GetClassByPosition(2, oPC))) return TRUE;
    if (GetIsArcaneClass(GetClassByPosition(3, oPC))) return TRUE;
    if (GetIsArcaneClass(GetClassByPosition(4, oPC))) return TRUE;
    if (GetIsArcaneClass(GetClassByPosition(5, oPC))) return TRUE;
    if (GetIsArcaneClass(GetClassByPosition(6, oPC))) return TRUE;
    if (GetIsArcaneClass(GetClassByPosition(7, oPC))) return TRUE;
    if (GetIsArcaneClass(GetClassByPosition(8, oPC))) return TRUE;

    return FALSE;
}
