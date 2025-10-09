void main()
{
 object oFoe=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);
 effect eCloud=EffectAreaOfEffect(AOE_PER_FOGKILL,"ss_acidfog004","ss_acidfog005","****");
 int nRndA=Random(2)+1;
 int nRndB=Random(7)+1;
 int nRndC=Random(3)+1;
 //int nRndD=Random(3)+1;
 location lFoe=GetLocation(oFoe);
 int nSpawn;
 int nCount=GetLocalInt(OBJECT_SELF,"GATECOUNT");

 if (!GetIsDead(OBJECT_SELF) && GetIsInCombat(OBJECT_SELF) && nRndB > 6 && nCount < 25)
  {
   SpeakString("The dead serve me! Soon you will join them.");

   switch (nRndC)
    {
     case 1:
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lFoe);
     ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloud,lFoe,45.0);

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"ghoul002",lFoe);
        }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"wight002",lFoe);
        }
     break;

     case 2:
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lFoe);
     ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloud,lFoe,45.0);

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"skeleton001",lFoe);
        }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"skeleton002",lFoe);
        }

     CreateObject(OBJECT_TYPE_CREATURE,"skeleton003",lFoe);
     break;

     case 3:
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lFoe);
     ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloud,lFoe,45.0);

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"wraith002",lFoe);
        }

     CreateObject(OBJECT_TYPE_CREATURE,"wraith003",lFoe);
     break;
   }

   SetLocalInt(OBJECT_SELF,"GATECOUNT",nCount+1);
  }

 /*if (!GetIsDead(OBJECT_SELF) && !GetIsInCombat(OBJECT_SELF) && nCount > 0)
  SetLocalInt(OBJECT_SELF,"GATECOUNT",0);*/

 ExecuteScript("nw_c2_default1", OBJECT_SELF);
}
