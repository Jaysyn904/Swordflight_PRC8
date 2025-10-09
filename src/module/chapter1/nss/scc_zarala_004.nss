int StartingConditional()
{
 if(GetLocalInt(GetModule(), "ZARPLOT") == 3 && GetLocked(GetObjectByTag("BBDoor16"))==TRUE)
        return TRUE;

    return FALSE;
}
