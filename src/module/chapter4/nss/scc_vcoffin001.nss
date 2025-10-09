int StartingConditional()
{
 if(GetLocalInt(OBJECT_SELF,"HAS_VAMPIRE") == 1)
        return TRUE;

 return FALSE;
}
