int StartingConditional()
{
 if(GetLocalInt(OBJECT_SELF, "EXPDONE") == TRUE)
        return TRUE;

    return FALSE;
}
