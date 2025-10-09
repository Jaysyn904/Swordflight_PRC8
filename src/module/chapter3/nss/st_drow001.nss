void main()
{
 object oPC=GetEnteringObject();
 object oArea=GetArea(OBJECT_SELF);
 int nAmbush=GetLocalInt(oArea,"DROWAMBUSH");
 location lSpwnA=GetLocation(GetObjectByTag("wp_drow101"));
 location lSpwnB=GetLocation(GetObjectByTag("wp_drow102"));
 location lSpwnC=GetLocation(GetObjectByTag("wp_drow103"));
 location lSpwnD=GetLocation(GetObjectByTag("wp_drow104"));
 location lSpwnE=GetLocation(GetObjectByTag("wp_drow105"));
 location lSpwnF=GetLocation(GetObjectByTag("wp_drow106"));
 location lSpwnG=GetLocation(GetObjectByTag("wp_drow107"));
 location lSpwnH=GetLocation(GetObjectByTag("wp_drow108"));
 location lSpwnI=GetLocation(GetObjectByTag("wp_drow201"));
 location lSpwnJ=GetLocation(GetObjectByTag("wp_drow202"));
 location lSpwnK=GetLocation(GetObjectByTag("wp_drow203"));
 location lSpwnL=GetLocation(GetObjectByTag("wp_drow204"));
 location lSpwnM=GetLocation(GetObjectByTag("wp_drow205"));
 location lSpwnN=GetLocation(GetObjectByTag("wp_drow206"));
 location lSpwnO=GetLocation(GetObjectByTag("wp_drow207"));
 location lSpwnP=GetLocation(GetObjectByTag("wp_drow208"));
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),1));
 effect ePort=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);

 if (!GetIsPC(oPC))
  return;

 if (nAmbush==1)
  {
   AssignCommand(oPC,ClearAllActions());

   if (nID==1)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"drow101",lSpwnA);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwnA);
     CreateObject(OBJECT_TYPE_CREATURE,"drow005",lSpwnB);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwnB);
     CreateObject(OBJECT_TYPE_CREATURE,"drow003",lSpwnC);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwnC);
     CreateObject(OBJECT_TYPE_CREATURE,"drow004",lSpwnD);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwnD);
     CreateObject(OBJECT_TYPE_CREATURE,"drow001",lSpwnE);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwnE);
     CreateObject(OBJECT_TYPE_CREATURE,"drow002",lSpwnF);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwnF);
     CreateObject(OBJECT_TYPE_CREATURE,"drow008",lSpwnG);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwnG);
     CreateObject(OBJECT_TYPE_CREATURE,"drow006",lSpwnH);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwnH);
    }

   else
    {
     CreateObject(OBJECT_TYPE_CREATURE,"drow101",lSpwnI);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwnI);
     CreateObject(OBJECT_TYPE_CREATURE,"drow005",lSpwnJ);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwnJ);
     CreateObject(OBJECT_TYPE_CREATURE,"drow003",lSpwnK);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwnK);
     CreateObject(OBJECT_TYPE_CREATURE,"drow004",lSpwnL);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwnL);
     CreateObject(OBJECT_TYPE_CREATURE,"drow001",lSpwnM);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwnM);
     CreateObject(OBJECT_TYPE_CREATURE,"drow002",lSpwnN);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwnN);
     CreateObject(OBJECT_TYPE_CREATURE,"drow008",lSpwnO);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwnO);
     CreateObject(OBJECT_TYPE_CREATURE,"drow006",lSpwnP);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwnP);
    }

   SetLocalInt(oArea,"DROWAMBUSH",2);
  }
}
