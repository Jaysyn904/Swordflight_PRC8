void main()
{
 object oFoe=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);
 effect eCloud=EffectAreaOfEffect(AOE_PER_FOGKILL,"ss_acidfog004","ss_acidfog005","****");
 int nRndA=Random(3)+2;
 int nRndB=Random(7)+1;
 int nRndC=Random(3)+1;
 //int nRndD=Random(3)+1;
 location lFoe=GetLocation(oFoe);
 int nSpawn;
 int nCount=GetLocalInt(OBJECT_SELF,"GATECOUNT");

 if (!GetIsDead(OBJECT_SELF) && GetIsInCombat(OBJECT_SELF) && nRndB > 6 && nCount < 25)
  {
   SpeakString("Why must I waste my time on an inferior being such as this? Come, my servants!");

   switch (nRndC)
    {
     case 1:
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lFoe);
     ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloud,lFoe,45.0);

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
         CreateObject(OBJECT_TYPE_CREATURE,"wisp001",lFoe);
        }

     break;

     case 3:
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lFoe);
     ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloud,lFoe,45.0);

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"quasit001",lFoe);
        }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"vrock001",lFoe);
        }


     CreateObject(OBJECT_TYPE_CREATURE,"nabassu001",lFoe);


     if (nRndA==1)
      CreateObject(OBJECT_TYPE_CREATURE,"nalfeshnee001",lFoe);

     else
       CreateObject(OBJECT_TYPE_CREATURE,"nabassu002",lFoe);

     break;
   }

   SetLocalInt(OBJECT_SELF,"GATECOUNT",nCount+1);
  }

 /*if (!GetIsDead(OBJECT_SELF) && !GetIsInCombat(OBJECT_SELF) && nCount > 0)
  SetLocalInt(OBJECT_SELF,"GATECOUNT",0);*/

 ExecuteScript("nw_c2_default1", OBJECT_SELF);
}
