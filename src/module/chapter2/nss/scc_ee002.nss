int StartingConditional()
{
 object oOoze=GetNearestCreature(CREATURE_TYPE_CLASS,CLASS_TYPE_OOZE,OBJECT_SELF,CREATURE_TYPE_IS_ALIVE,TRUE);

 if (GetTag(oOoze)=="eeslime001")
  return TRUE;

 return FALSE;
}
