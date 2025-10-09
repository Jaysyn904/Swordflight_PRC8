void main()
{
 object oFoe=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_GATE);
 effect eCloudF=EffectAreaOfEffect(AOE_PER_FOGFIRE,"ss_firefog001","ss_firefog002","****");
 effect eCloudC=EffectAreaOfEffect(AOE_PER_FOGMIND,"ss_coldfog001","ss_coldfog002","****");
 //int nRndA=Random(2)+1;
 //int nRndB=Random(5)+1;
 int nRndC=Random(9)+1;
 //int nRndD=Random(3)+1;
 int nRndE=Random(7)+1;
 location lFoe=GetLocation(oFoe);
 int nSpawn;
 int nCount=GetLocalInt(OBJECT_SELF,"GATECOUNT");
 int nType=GetLocalInt(OBJECT_SELF,"TYPECOUNT")+1;
 string sID="wp_fiendcmbt00"+IntToString(nRndC);
 object oSpwn=GetNearestObjectByTag(sID);
 location lSpwn=GetLocation(oSpwn);

 if (GetDistanceBetween(oSpwn,oFoe) > 15.0 || nRndE > 6)
  lSpwn=lFoe;

 if (!GetIsDead(OBJECT_SELF) && GetIsInCombat(OBJECT_SELF)) //&& nRndB > 4)  //&& nCount < 15)
  {
   if (nCount==4)
    {
     SpeakString("Behold! The pits of hell open!");

     switch (nType)
      {
       case 1:
       ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwn);
       ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloudF,lSpwn,45.0);
       CreateObject(OBJECT_TYPE_CREATURE,"imp001",lSpwn);
       CreateObject(OBJECT_TYPE_CREATURE,"imp001",lSpwn);
       CreateObject(OBJECT_TYPE_CREATURE,"hellhound003",lSpwn);
       SetLocalInt(OBJECT_SELF,"TYPECOUNT",nType);
       break;

       case 2:
       ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwn);
       ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloudC,lSpwn,45.0);
       CreateObject(OBJECT_TYPE_CREATURE,"gelugon001",lSpwn);
       CreateObject(OBJECT_TYPE_CREATURE,"gelugon001",lSpwn);
       SetLocalInt(OBJECT_SELF,"TYPECOUNT",nType);
       break;

       case 3:
       ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwn);
       ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloudF,lSpwn,45.0);
       CreateObject(OBJECT_TYPE_CREATURE,"cornugon001",lSpwn);
       CreateObject(OBJECT_TYPE_CREATURE,"erinyes001",lSpwn);
       SetLocalInt(OBJECT_SELF,"TYPECOUNT",0);
       break;
      }

     SetLocalInt(OBJECT_SELF,"GATECOUNT",0);
    }

   else
    SetLocalInt(OBJECT_SELF,"GATECOUNT",nCount+1);
  }



 /*if (!GetIsDead(OBJECT_SELF) && !GetIsInCombat(OBJECT_SELF) && nCount > 0)
  SetLocalInt(OBJECT_SELF,"GATECOUNT",0);*/

 ExecuteScript("nw_c2_default1", OBJECT_SELF);
}
