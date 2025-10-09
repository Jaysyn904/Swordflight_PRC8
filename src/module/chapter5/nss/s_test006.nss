void main()
{
 //Make Nearest enemy non-hostile, use for debugging if one somehow makes a plot-critical character hostile.
 object oPC=GetFirstPC();
 object oEnemy=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY,oPC,1,CREATURE_TYPE_IS_ALIVE,TRUE);

 SetIsTemporaryNeutral(oPC,oEnemy);
 SetIsTemporaryNeutral(oEnemy,oPC);
 AssignCommand(oEnemy,ClearAllActions());
}
