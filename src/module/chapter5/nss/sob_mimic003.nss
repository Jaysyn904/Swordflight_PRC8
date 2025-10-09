//Causes chest to transform into a mimic when opened
void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc, TRUE);
}

void main()
{

 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC);

 SignalEvent(OBJECT_SELF,EventUserDefined(100));
 FloatingTextStringOnCreature("What appeared to be a chest reveals itself as a mimic and attacks!",oPC);
}
