void main()
{
 object oFoe=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_GATE);
 effect eCloudF=EffectAreaOfEffect(AOE_PER_FOGFIRE,"ss_firefog001","ss_firefog002","****");
 effect eCloudC=EffectAreaOfEffect(AOE_PER_FOGMIND,"ss_coldfog001","ss_coldfog002","****");
 effect eCloudA=EffectAreaOfEffect(AOE_PER_FOGACID,"ss_acidfog001","ss_acidfog002","****");
 int nRndA=Random(2)+1;
 int nRndB=Random(7)+1;
 int nRndC=Random(4)+1;
 //int nRndD=Random(3)+1;
 location lFoe=GetLocation(oFoe);
 int nSpawn;
 int nCount=GetLocalInt(OBJECT_SELF,"GATECOUNT");

 if (!GetIsDead(OBJECT_SELF) && GetIsInCombat(OBJECT_SELF) && nRndB > 6 && nCount < 25)
  {
   SpeakString("Behold! The pits of hell open!");

   switch (nRndC)
    {
     case 1:
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lFoe);
     ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloudF,lFoe,45.0);

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"imp001",lFoe);
        }

     for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"hellhound003",lFoe);
        }

     if (nRndA==1)
      CreateObject(OBJECT_TYPE_CREATURE,"erinyes001",lFoe);

     break;

     case 2:
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lFoe);
     ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloudC,lFoe,45.0);
     CreateObject(OBJECT_TYPE_CREATURE,"halffiend002",lFoe);
     CreateObject(OBJECT_TYPE_CREATURE,"halffiend002",lFoe);
     CreateObject(OBJECT_TYPE_CREATURE,"halffiend004",lFoe);
     break;

     case 3:
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lFoe);
     ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloudF,lFoe,45.0);
     CreateObject(OBJECT_TYPE_CREATURE,"halffiend001",lFoe);
     CreateObject(OBJECT_TYPE_CREATURE,"halffiend001",lFoe);
     CreateObject(OBJECT_TYPE_CREATURE,"halffiend003",lFoe);
     break;

    case 4:
    ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lFoe);
    ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloudA,lFoe,45.0);

    for (nSpawn=1; nSpawn <= nRndA; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"erinyes001",lFoe);
        }

    CreateObject(OBJECT_TYPE_CREATURE,"halffiend003",lFoe);
    break;
   }

   SetLocalInt(OBJECT_SELF,"GATECOUNT",nCount+1);
  }

 /*if (!GetIsDead(OBJECT_SELF) && !GetIsInCombat(OBJECT_SELF) && nCount > 0)
  SetLocalInt(OBJECT_SELF,"GATECOUNT",0);*/

 ExecuteScript("nw_c2_default1", OBJECT_SELF);
}
