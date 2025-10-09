void main()
{
 //object oCreature = GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR, PLAYER_CHAR_IS_PC);
 object oCreature=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY);
 int nDone=GetLocalInt(OBJECT_SELF,"SIGNALDONE");

 if (GetIsObjectValid(oCreature) == TRUE && GetDistanceToObject(oCreature) < 10.0 && nDone==FALSE)
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(100));
   SetLocalInt(OBJECT_SELF,"SIGNALDONE",TRUE);
  }
}
