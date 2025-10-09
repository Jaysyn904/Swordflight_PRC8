void main()
{
 object oArea=GetObjectByTag("ar_dhalla001");
 int nGhostA=GetLocalInt(oArea,"DGHOST101");
 int nGhostB=GetLocalInt(oArea,"DGHOST102");
 int nGhostC=GetLocalInt(oArea,"DGHOST103");
 int nGhostD=GetLocalInt(oArea,"DGHOST104");
 int nGhostE=GetLocalInt(oArea,"DGHOST105");
 int nGhostF=GetLocalInt(oArea,"DGHOST106");
 int nGhostG=GetLocalInt(oArea,"DGHOST107");
 int nGhostH=GetLocalInt(oArea,"DGHOST108");
 location lGhostA=GetLocation(GetObjectByTag("wp_dwarfbone101"));
 location lGhostB=GetLocation(GetObjectByTag("wp_dwarfbone102"));
 location lGhostC=GetLocation(GetObjectByTag("wp_dwarfbone103"));
 location lGhostD=GetLocation(GetObjectByTag("wp_dwarfbone104"));
 location lGhostE=GetLocation(GetObjectByTag("wp_dwarfbone105"));
 location lGhostF=GetLocation(GetObjectByTag("wp_dwarfbone106"));
 location lGhostG=GetLocation(GetObjectByTag("wp_dwarfbone107"));
 location lGhostH=GetLocation(GetObjectByTag("wp_dwarfbone108"));

 if (nGhostA==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"dwarfghost001",lGhostA,FALSE,"dwarfghost101");
     SetLocalInt(oArea,"DGHOST101",1);
    }

   if (nGhostB==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"dwarfghost001",lGhostB,FALSE,"dwarfghost102");
     SetLocalInt(oArea,"DGHOST102",1);
    }

   if (nGhostC==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"dwarfghost001",lGhostC,FALSE,"dwarfghost103");
     SetLocalInt(oArea,"DGHOST103",1);
    }

   if (nGhostD==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"dwarfghost001",lGhostD,FALSE,"dwarfghost104");
     SetLocalInt(oArea,"DGHOST104",1);
    }

   if (nGhostE==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"dwarfghost001",lGhostE,FALSE,"dwarfghost105");
     SetLocalInt(oArea,"DGHOST105",1);
    }

   if (nGhostF==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"dwarfghost001",lGhostF,FALSE,"dwarfghost106");
     SetLocalInt(oArea,"DGHOST106",1);
    }

   if (nGhostG==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"dwarfghost001",lGhostG,FALSE,"dwarfghost107");
     SetLocalInt(oArea,"DGHOST107",1);
    }

   if (nGhostH==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"dwarfghost001",lGhostH,FALSE,"dwarfghost108");
     SetLocalInt(oArea,"DGHOST108",1);
    }


 ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
