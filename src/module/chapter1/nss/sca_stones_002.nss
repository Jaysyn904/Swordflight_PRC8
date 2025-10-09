void main()
{
 object oPC=GetPCSpeaker();
 object oSkel=GetNearestObjectByTag("skelgladiator001");

 SetIsTemporaryEnemy(oPC,oSkel);
 AssignCommand(oSkel,ActionAttack(oPC));
}
