//Arrange to have some commoners milling about during the day, but not at night.
void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"SPAWNDONE");
 object oReference=GetObjectByTag("wp_templeexit001");
 location lSpawnA=GetLocation(GetObjectByTag("wp_cmnrspwnpt401"));
 location lSpawnB=GetLocation(GetObjectByTag("wp_cmnrspwnpt402"));
 location lSpawnC=GetLocation(GetObjectByTag("wp_cmnrspwnpt403"));
 location lSpawnD=GetLocation(GetObjectByTag("wp_cmnrspwnpt404"));
 location lSpawnE=GetLocation(GetObjectByTag("wp_cmnrspwnpt405"));
 location lSpawnF=GetLocation(GetObjectByTag("wp_cmnrspwnpt406"));
 location lSpawnG=GetLocation(GetObjectByTag("wp_cmnrspwnpt407"));
 object oCommoner=GetNearestObjectByTag("commoner001",oReference,1);
 int nRemoveA;
 int nRemoveB=1;
 object oWrkpt=GetObjectByTag("wp_spwnwrkr001");
 object oBasket=GetObjectByTag("pl_basket401");
 object oHammer=GetItemPossessedBy(oBasket,"simplehammer001");
 object oChisel=GetItemPossessedBy(oBasket,"chisel001");
 int nDoneB=GetLocalInt(OBJECT_SELF,"WORKER");
 object oSign=GetObjectByTag("pl_sign401");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_worktool");

 if (!GetIsPC(oPC))
  return;

 if (!GetIsNight() && nDone==FALSE)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"commoner002",lSpawnA);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnB);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner002",lSpawnC);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnD);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner002",lSpawnE);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner001",lSpawnF);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner002",lSpawnG);
   SetLocalInt(OBJECT_SELF,"SPAWNDONE",TRUE);
  }

 if (GetIsNight() && nDone==TRUE)
  {
   for (nRemoveA=1; nRemoveA <=7; nRemoveA++)
    {
     DestroyObject(oCommoner);
     nRemoveB++;
     oCommoner=GetNearestObjectByTag("commoner001",oReference,nRemoveB);
    }

   SetLocalInt(OBJECT_SELF,"SPAWNDONE",FALSE);
  }

 if (!GetIsObjectValid(oHammer) && !GetIsObjectValid(oChisel) && nDoneB==0)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"workman002",GetLocation(oWrkpt));
   SetLocalInt(OBJECT_SELF,"WORKER",1);
  }

 if (nJournal==2 && nDoneB==1)
  {
   SetDescription(oSign,"Temple of Selune");
   DestroyObject(GetObjectByTag("workman002"));
   SetLocalInt(OBJECT_SELF,"WORKER",2);
  }
}
