//Modified version X0_D2_HEN_FIRED
//Allows PC to rehire Zarala if he somehow succeeds in firing her
//useful to have this here during testing and debugging

#include "x0_i0_henchman"

int StartingConditional()
{
    if (GetLocalInt(GetModule(),"ZARALA") >=1 && !GetIsHired() && GetPlayerHasHired(GetPCSpeaker()))
        return TRUE;
    return FALSE;
}
