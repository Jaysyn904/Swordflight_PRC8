void main()
{
 object oPC=GetEnteringObject();
 int nDoneA=GetLocalInt(OBJECT_SELF,"DAYDONE");
 int nDoneB=GetLocalInt(OBJECT_SELF,"NIGHTDONE");
 object oReference=GetObjectByTag("wp_slumexit001");
 location lSpawnA=GetLocation(GetObjectByTag("wp_cmnrspwnpt601"));
 location lSpawnB=GetLocation(GetObjectByTag("wp_cmnrspwnpt602"));
 location lSpawnC=GetLocation(GetObjectByTag("wp_cmnrspwnpt603"));
 location lSpawnD=GetLocation(GetObjectByTag("wp_cmnrspwnpt604"));
 location lSpawnE=GetLocation(GetObjectByTag("wp_cmnrspwnpt605"));
 location lSpawnF=GetLocation(GetObjectByTag("wp_cmnrspwnpt606"));
 location lSpawnG=GetLocation(GetObjectByTag("wp_cmnrspwnpt607"));
 location lSpawnH=GetLocation(GetObjectByTag("wp_cmnrspwnpt608"));
 location lSpawnI=GetLocation(GetObjectByTag("wp_cmnrspwnpt609"));
 location lSpawnJ=GetLocation(GetObjectByTag("wp_cmnrspwnpt610"));
 location lSpawnK=GetLocation(GetObjectByTag("wp_cmnrspwnpt611"));
 location lSpawnL=GetLocation(GetObjectByTag("wp_cmnrspwnpt612"));
 location lSpawnM=GetLocation(GetObjectByTag("wp_cmnrspwnpt613"));
 location lSpawnN=GetLocation(GetObjectByTag("wp_cmnrspwnpt614"));
 location lSpawnO=GetLocation(GetObjectByTag("wp_cmnrspwnpt615"));
 location lSpawnP=GetLocation(GetObjectByTag("wp_cmnrspwnpt616"));
 location lSpawnQ=GetLocation(GetObjectByTag("wp_cmnrspwnpt617"));
 location lSpawnR=GetLocation(GetObjectByTag("wp_cmnrspwnpt618"));
 location lSpawnS=GetLocation(GetObjectByTag("wp_cmnrspwnpt619"));
 object oCommoner=GetNearestObjectByTag("commoner006",oReference,1);
 object oBeggar=GetNearestObjectByTag("commoner005",oReference,1);
 int nRemoveA;
 int nRemoveB=1;
 int nRemoveC;
 int nRemoveD=1;
 int nRemoveE;
 int nRemoveF=1;
 int nRemoveG;
 int nRemoveH=1;
 object oBegptA=GetObjectByTag("wp_beggar601");
 object oBegptB=GetObjectByTag("wp_beggar602");
 object oBegptC=GetObjectByTag("wp_beggar603");
 object oSleeper=GetNearestObjectByTag("commoner008",oReference,1);
 object oBegbed=GetNearestObjectByTag("begbed001",oReference,1);

 if (!GetIsPC(oPC))
  return;

 if (!GetIsNight() && nDoneA==FALSE)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnA);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner007",lSpawnB);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnC);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner007",lSpawnD);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnE);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner007",lSpawnF);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnG);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnH);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnI);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnJ);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnK);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner007",lSpawnL);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnM);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner007",lSpawnN);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner006",lSpawnO);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner005",lSpawnP);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner005",lSpawnQ);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner005",lSpawnR);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner005",lSpawnS);

   SetLocalInt(OBJECT_SELF,"DAYDONE",TRUE);
  }

 if (!GetIsNight() && nDoneB==TRUE)
  {
   for (nRemoveE=1; nRemoveE <=3; nRemoveE++)
      {
       DestroyObject(oBegbed);
       nRemoveF++;
       oBegbed=GetNearestObjectByTag("begbed001",oReference,nRemoveF);
      }

   for (nRemoveG=1; nRemoveG <=3; nRemoveG++)
      {
       DestroyObject(oSleeper);
       nRemoveH++;
       oSleeper=GetNearestObjectByTag("commoner008",oReference,nRemoveH);
      }

   SetLocalInt(OBJECT_SELF,"NIGHTDONE",FALSE);
  }

 if (GetIsNight() && nDoneA==TRUE)
  {
   for (nRemoveA=1; nRemoveA <=15; nRemoveA++)
    {
     DestroyObject(oCommoner);
     nRemoveB++;
     oCommoner=GetNearestObjectByTag("commoner006",oReference,nRemoveB);
    }

   for (nRemoveC=1; nRemoveC <=4; nRemoveC++)
      {
       DestroyObject(oBeggar);
       nRemoveD++;
       oBeggar=GetNearestObjectByTag("commoner005",oReference,nRemoveD);
      }

   SetLocalInt(OBJECT_SELF,"DAYDONE",FALSE);
  }

 if (GetIsNight() && nDoneB==FALSE)
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"plc_throwrug",GetLocation(oBegptA),FALSE,"begbed001"); //plc_bedrolls
   CreateObject(OBJECT_TYPE_PLACEABLE,"plc_throwrug",GetLocation(oBegptB),FALSE,"begbed001");
   CreateObject(OBJECT_TYPE_PLACEABLE,"plc_throwrug",GetLocation(oBegptC),FALSE,"begbed001");
   CreateObject(OBJECT_TYPE_CREATURE,"commoner008",GetLocation(oBegptA));
   CreateObject(OBJECT_TYPE_CREATURE,"commoner008",GetLocation(oBegptB));
   CreateObject(OBJECT_TYPE_CREATURE,"commoner008",GetLocation(oBegptC));

   SetLocalInt(OBJECT_SELF,"NIGHTDONE",TRUE);
  }
}
