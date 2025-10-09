//Arrange to have some commoners milling about during the day, but not at night.
void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"SPAWNDONE");
 object oReference=GetObjectByTag("wp_dockexit001");
 location lSpawnA=GetLocation(GetObjectByTag("wp_cmnrspwnpt501"));
 location lSpawnB=GetLocation(GetObjectByTag("wp_cmnrspwnpt502"));
 location lSpawnC=GetLocation(GetObjectByTag("wp_cmnrspwnpt503"));
 location lSpawnD=GetLocation(GetObjectByTag("wp_cmnrspwnpt504"));
 location lSpawnE=GetLocation(GetObjectByTag("wp_cmnrspwnpt505"));
 location lSpawnF=GetLocation(GetObjectByTag("wp_cmnrspwnpt506"));
 location lSpawnG=GetLocation(GetObjectByTag("wp_cmnrspwnpt507"));
 location lSpawnH=GetLocation(GetObjectByTag("wp_cmnrspwnpt508"));
 location lSpawnI=GetLocation(GetObjectByTag("wp_cmnrspwnpt509"));
 location lSpawnJ=GetLocation(GetObjectByTag("wp_cmnrspwnpt510"));
 location lSpawnK=GetLocation(GetObjectByTag("wp_cmnrspwnpt511"));
 location lSpawnL=GetLocation(GetObjectByTag("wp_cmnrspwnpt512"));
 location lSpawnM=GetLocation(GetObjectByTag("wp_cmnrspwnpt513"));
 object oCommoner=GetNearestObjectByTag("commoner003",oReference,1);
 int nRemoveA;
 int nRemoveB=1;
 object oGullA=GetObjectByTag("seagull101");
 object oGullB=GetObjectByTag("seagull102");
 object oGullC=GetObjectByTag("seagull103");

 if (!GetIsPC(oPC))
  return;

 if (!GetIsNight() && nDone==FALSE)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"commoner003",lSpawnA);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner003",lSpawnB);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner003",lSpawnC);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner003",lSpawnD);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner003",lSpawnE);
   CreateObject(OBJECT_TYPE_CREATURE,"sailor001",lSpawnF);
   CreateObject(OBJECT_TYPE_CREATURE,"sailor001",lSpawnG);
   CreateObject(OBJECT_TYPE_CREATURE,"sailor001",lSpawnH);
   CreateObject(OBJECT_TYPE_CREATURE,"sailor001",lSpawnI);
   CreateObject(OBJECT_TYPE_CREATURE,"sailor001",lSpawnJ);
   CreateObject(OBJECT_TYPE_CREATURE,"sailor001",lSpawnK);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner003",lSpawnL);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner003",lSpawnM);

   if (GetIsObjectValid(oGullA) && !GetIsDead(oGullA))
    {
     AssignCommand(oGullA,JumpToObject(GetObjectByTag("wp_gull101a")));
    }

   if (GetIsObjectValid(oGullB) && !GetIsDead(oGullB))
    {
     AssignCommand(oGullB,JumpToObject(GetObjectByTag("wp_gull102a")));
    }

   if (GetIsObjectValid(oGullC) && !GetIsDead(oGullC))
    {
     AssignCommand(oGullC,JumpToObject(GetObjectByTag("wp_gull103a")));
    }


   SetLocalInt(OBJECT_SELF,"SPAWNDONE",TRUE);
  }

 if (GetIsNight() && nDone==TRUE)
  {
   for (nRemoveA=1; nRemoveA <=13; nRemoveA++)
    {
     DestroyObject(oCommoner);
     nRemoveB++;
     oCommoner=GetNearestObjectByTag("commoner003",oReference,nRemoveB);
    }

   if (GetIsObjectValid(oGullA) && !GetIsDead(oGullA))
    {
     AssignCommand(oGullA,JumpToObject(GetObjectByTag("wp_gull101b")));
    }

   if (GetIsObjectValid(oGullB) && !GetIsDead(oGullB))
    {
     AssignCommand(oGullB,JumpToObject(GetObjectByTag("wp_gull102b")));
    }

   if (GetIsObjectValid(oGullC) && !GetIsDead(oGullC))
    {
     AssignCommand(oGullC,JumpToObject(GetObjectByTag("wp_gull103b")));
    }

   SetLocalInt(OBJECT_SELF,"SPAWNDONE",FALSE);
  }

}
