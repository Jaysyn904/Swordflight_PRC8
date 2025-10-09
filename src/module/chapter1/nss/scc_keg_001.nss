int StartingConditional()
{
 object oBandit=
 GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_FRIEND,
 OBJECT_SELF,1,CREATURE_TYPE_IS_ALIVE,TRUE);

 if (GetTag(oBandit) == "bandit005")
  return FALSE;

 return TRUE;
}
