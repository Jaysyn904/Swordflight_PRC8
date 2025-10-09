//Have Henchman join immediately for testing purposes.

int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(),"a_testobject001")))
   return TRUE;

 return FALSE;
}
