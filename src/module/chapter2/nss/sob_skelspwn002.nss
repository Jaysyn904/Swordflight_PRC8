void main()
{
 object oCreature = GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR, PLAYER_CHAR_IS_PC);

 if (GetIsObjectValid(oCreature) == TRUE && GetDistanceToObject(oCreature) < 10.0)
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(100));
  }
}
