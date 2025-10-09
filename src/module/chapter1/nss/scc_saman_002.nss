int StartingConditional()
{
 if (GetLocalInt(OBJECT_SELF,"PCTALK") == 4 && GetLocked(GetObjectByTag("BBDoor17"))==TRUE)
   return TRUE;

 return FALSE;
}
