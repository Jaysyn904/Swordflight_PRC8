//Turns statue into gargoyle, based on "nw_o2_gargoyle"

void main()
{
   object oCreature=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR, PLAYER_CHAR_IS_PC);
   object oSelf=OBJECT_SELF;
   location lSelf=GetLocation(oSelf);

   if (GetIsObjectValid(oCreature) == TRUE && GetDistanceToObject(oCreature) < 10.0)
   {
    SignalEvent(OBJECT_SELF,EventUserDefined(100));
   }
}
