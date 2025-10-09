void main()
{
 object oFoe=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY);
 effect eCloud=EffectAreaOfEffect(AOE_PER_FOGKILL,"ss_bugfog001","ss_bugfog002","****");
 int nRndA=Random(2)+1;
 int nRndB=Random(7)+1;
 int nRndC=Random(6)+3;
 //int nRndD=Random(3)+1;
 location lFoe=GetLocation(oFoe);
 int nSpawn;
 int nCount=GetLocalInt(OBJECT_SELF,"GATECOUNT");

 if (!GetIsDead(OBJECT_SELF) && GetIsInCombat(OBJECT_SELF) && nRndB > 3 && nCount < 18)
  {
   SpeakString("A mass of biting, stinging insects swarms around you.");

   switch (nRndA)
    {
     case 1:
     ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloud,lFoe,24.0);
     SpeakString("A mass of biting, stinging insects swarms around you.");
     break;

     case 2:

     for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"ratdire002",lFoe);
        }

     SpeakString("A group of dire rats bursts out of small openings in the floor and walls and attacks.");
     break;
   }

   SetLocalInt(OBJECT_SELF,"GATECOUNT",nCount+1);
  }

 /*if (!GetIsDead(OBJECT_SELF) && !GetIsInCombat(OBJECT_SELF) && nCount > 0)
  SetLocalInt(OBJECT_SELF,"GATECOUNT",0);*/

 ExecuteScript("nw_c2_default1", OBJECT_SELF);
}
