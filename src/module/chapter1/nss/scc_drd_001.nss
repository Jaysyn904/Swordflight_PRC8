//Check if player is a druid.
//also includes random factor.
int StartingConditional()
{
 int ndr = d6(1);
 if (ndr > 1)
  return FALSE;


 if(GetLevelByClass(CLASS_TYPE_DRUID, GetPCSpeaker()) >= 1)
    return TRUE;

 return FALSE;
}
