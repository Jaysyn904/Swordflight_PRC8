//Arrange to have some commoners milling about during the day, but not at night.

#include "s_library001"

void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"SPAWNDONE");
 object oReference=GetObjectByTag("wp_merchantexit001");
 location lSpawnA=GetLocation(GetObjectByTag("wp_cmnrspwnpt201"));
 location lSpawnB=GetLocation(GetObjectByTag("wp_cmnrspwnpt202"));
 location lSpawnC=GetLocation(GetObjectByTag("wp_cmnrspwnpt203"));
 location lSpawnD=GetLocation(GetObjectByTag("wp_cmnrspwnpt204"));
 location lSpawnE=GetLocation(GetObjectByTag("wp_cmnrspwnpt205"));
 location lSpawnF=GetLocation(GetObjectByTag("wp_cmnrspwnpt206"));
 location lSpawnG=GetLocation(GetObjectByTag("wp_cmnrspwnpt207"));
 location lSpawnH=GetLocation(GetObjectByTag("wp_cmnrspwnpt208"));
 location lSpawnI=GetLocation(GetObjectByTag("wp_cmnrspwnpt209"));
 location lSpawnJ=GetLocation(GetObjectByTag("wp_cmnrspwnpt210"));
 location lSpawnK=GetLocation(GetObjectByTag("wp_cmnrspwnpt211"));
 location lSpawnL=GetLocation(GetObjectByTag("wp_cmnrspwnpt212"));
 location lSpawnM=GetLocation(GetObjectByTag("wp_cmnrspwnpt213"));
 location lSpawnN=GetLocation(GetObjectByTag("wp_cmnrspwnpt214"));
 location lSpawnO=GetLocation(GetObjectByTag("wp_cmnrspwnpt215"));
 location lSpawnP=GetLocation(GetObjectByTag("wp_cmnrspwnpt216"));
 location lSpawnQ=GetLocation(GetObjectByTag("wp_mrchntspwnpt201"));
 object oCommoner=GetNearestObjectByTag("commoner001",oReference,1);
 int nRemoveA;
 int nRemoveB=1;
 object oSlave=GetObjectByTag("sharslave001");
 int nSlave=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_sharslave");
 object oBox=GetObjectByTag("pl_slaverbox001");
 location lTqA=GetLocation(GetObjectByTag("wp_tqmrchnt001"));
 location lTqB=GetLocation(GetObjectByTag("wp_tqmrchnt002"));
 object oTqA=GetObjectByTag("tqmerchant001");
 object oTqB=GetObjectByTag("tqwagon001");
 object oDH=GetObjectByTag("dwarfhater001");

 if (!GetIsPC(oPC))
  return;

 if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ilmt") >= 2 && GetLocalInt(OBJECT_SELF,"TQSPAWN")==FALSE)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"tqmerchant001",lTqA);
   CreateObject(OBJECT_TYPE_PLACEABLE,"tqwagon001",lTqB);
   SetLocalInt(OBJECT_SELF,"TQSPAWN",TRUE);
  }

 if (GetLocalInt(GetModule(),"MAINQUEST") > 3 || GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_bamot")==3)
  {
   if (GetIsObjectValid(oTqA))
    DestroyObject(oTqA);

   if (GetIsObjectValid(oTqB))
    DestroyObject(oTqB);
  }

 if (GetIsObjectValid(oSlave) && nSlave==8)
  {
   SetPlotFlag(oSlave,FALSE);
   DestroyObject(oSlave);
  }

 if (GetIsObjectValid(oDH) && GetLocalInt(oDH,"PCTALK")==3)
  {
   DestroyObject(oDH);
  }

 if (GetLocalInt(OBJECT_SELF,"BOXDONE")==FALSE)
  {
   MakeIndestructible(oBox);
   SetLocalInt(OBJECT_SELF,"BOXDONE",TRUE);
  }

 if (!GetIsNight() && nDone==FALSE)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnA);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner002",lSpawnB);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnC);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner002",lSpawnD);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnE);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnF);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner002",lSpawnG);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnH);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnI);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnJ);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnK);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnL);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner002",lSpawnM);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnN);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner002",lSpawnO);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnP);
   CreateObject(OBJECT_TYPE_CREATURE,"merchant001",lSpawnQ);

   SetLocalInt(OBJECT_SELF,"SPAWNDONE",TRUE);
  }

 if (GetIsNight() && nDone==TRUE)
  {
   for (nRemoveA=1; nRemoveA <=16; nRemoveA++)
    {
     DestroyObject(oCommoner);
     nRemoveB++;
     oCommoner=GetNearestObjectByTag("commoner001",oReference,nRemoveB);
    }

   DestroyObject(GetObjectByTag("merchant001"));
   SetLocalInt(OBJECT_SELF,"SPAWNDONE",FALSE);
  }

}
