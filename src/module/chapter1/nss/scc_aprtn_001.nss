int StartingConditional()
{
 int nOrbdest=GetLocalInt(GetArea(OBJECT_SELF),"ORBDEST");

 if (nOrbdest >= 3)
   return TRUE;

 return FALSE;
}
