void main()
{
 object oEnter=GetEnteringObject();
 location lEnter=GetLocation(oEnter);
 effect eStone=EffectAreaOfEffect(AOE_PER_STONEHOLD);
 int nCount=GetLocalInt(OBJECT_SELF,"STRIKEDONE");
 int nRnd=Random(5)+1;
 int nCheck=nCount+nRnd;

 if (GetEncounterActive(OBJECT_SELF) && GetIsEnemy(oEnter))
  {
   if (nCount < 1 || nCheck < 6)
    {
     ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eStone,lEnter,20.0);
     FloatingTextStringOnCreature("The stone on the ground here appears to rise up and strike at you.",oEnter);
    }

   if (nCount < 4)
    {
     SetLocalInt(OBJECT_SELF,"STRIKEDONE",nCount+1);
    }
  }
}
