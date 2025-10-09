int StartingConditional()
{
 if (GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(),"slavekey001")))
  return TRUE;

 return FALSE;
}
