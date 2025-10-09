void main()
{
 object oFoe=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_CELESTIAL);
 effect eCloud=EffectAreaOfEffect(AOE_PER_FOGKILL,"ss_acidfog004","ss_acidfog005","****");
 int nRndA=Random(2)+1;
 int nRndB=Random(7)+1;
 int nRndC=Random(3)+1;
 //int nRndD=Random(3)+1;
 object oSpwn= GetObjectByTag("wp_celestial001");
 location lSpwn=GetLocation(oSpwn);
 int nSpawn;
 int nCount=GetLocalInt(OBJECT_SELF,"GATECOUNT");

 if (!GetIsDead(OBJECT_SELF) && GetIsInCombat(OBJECT_SELF) && nCount < 10)
  {
   AssignCommand(oSpwn,SpeakString("Additional Celestials come through the portal."));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwn);

   if (nCount < 1)
    {
     for (nSpawn=1; nSpawn <= nRndC+1; nSpawn++)
       {
        CreateObject(OBJECT_TYPE_CREATURE,"archon005",lSpwn);
       }

     CreateObject(OBJECT_TYPE_CREATURE,"archon006",lSpwn);
     CreateObject(OBJECT_TYPE_CREATURE,"archon006",lSpwn);
     CreateObject(OBJECT_TYPE_CREATURE,"archon007",lSpwn);
    }

   else if (nRndB > 5)
    {
     switch (nRndA)
      {
        case 1:

        for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
           {
            CreateObject(OBJECT_TYPE_CREATURE,"archon005",lSpwn);
           }

       CreateObject(OBJECT_TYPE_CREATURE,"archon006",lSpwn);
       CreateObject(OBJECT_TYPE_CREATURE,"archon007",lSpwn);
       break;

       case 2:

       CreateObject(OBJECT_TYPE_CREATURE,"archon005",lSpwn);
       CreateObject(OBJECT_TYPE_CREATURE,"archon005",lSpwn);

       for (nSpawn=1; nSpawn <= nRndC; nSpawn++)
           {
            CreateObject(OBJECT_TYPE_CREATURE,"archon006",lSpwn);
           }

       break;
      }
     }

   SetLocalInt(OBJECT_SELF,"GATECOUNT",nCount+1);
  }

 /*if (!GetIsDead(OBJECT_SELF) && !GetIsInCombat(OBJECT_SELF) && nCount > 0)
  SetLocalInt(OBJECT_SELF,"GATECOUNT",0);*/

 ExecuteScript("nw_c2_default1", OBJECT_SELF);
}
