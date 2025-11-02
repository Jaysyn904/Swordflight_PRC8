void main()
{
 object oArea=GetObjectByTag("ar_udarkb006");
 int nGhostA=GetLocalInt(oArea,"SVRFGHOST101");
 int nGhostB=GetLocalInt(oArea,"SVRFGHOST102");
 int nGhostC=GetLocalInt(oArea,"SVRFGHOST103");
 int nGhostD=GetLocalInt(oArea,"SVRFGHOST104");
 int nGhostE=GetLocalInt(oArea,"SVRFGHOST105");
 int nGhostF=GetLocalInt(oArea,"SVRFGHOST106");
 int nGhostG=GetLocalInt(oArea,"SVRFGHOST107");
 int nGhostH=GetLocalInt(oArea,"SVRFGHOST108");
 int nGhostI=GetLocalInt(oArea,"SVRFGHOST109");
 int nGhostJ=GetLocalInt(oArea,"SVRFGHOST110");
 location lGhostA=GetLocation(GetObjectByTag("wp_gnomebone101"));
 location lGhostB=GetLocation(GetObjectByTag("wp_gnomebone102"));
 location lGhostC=GetLocation(GetObjectByTag("wp_gnomebone103"));
 location lGhostD=GetLocation(GetObjectByTag("wp_gnomebone104"));
 location lGhostE=GetLocation(GetObjectByTag("wp_gnomebone105"));
 location lGhostF=GetLocation(GetObjectByTag("wp_gnomebone106"));
 location lGhostG=GetLocation(GetObjectByTag("wp_gnomebone107"));
 location lGhostH=GetLocation(GetObjectByTag("wp_gnomebone108"));
 location lGhostI=GetLocation(GetObjectByTag("wp_gnomebone109"));
 location lGhostJ=GetLocation(GetObjectByTag("wp_gnomebone110"));

 if (nGhostA==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"ghostgnome001",lGhostA,FALSE,"ghostgnome101");
     CreateObject(OBJECT_TYPE_CREATURE,"wraithspider001",lGhostA);
     SetLocalInt(oArea,"SVRFGHOST101",1);
    }

   if (nGhostB==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"ghostgnome001",lGhostB,FALSE,"ghostgnome102");
     CreateObject(OBJECT_TYPE_CREATURE,"wraithspider001",lGhostB);
     SetLocalInt(oArea,"SVRFGHOST102",1);
    }

   if (nGhostC==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"ghostgnome001",lGhostC,FALSE,"ghostgnome103");
     CreateObject(OBJECT_TYPE_CREATURE,"wraithspider001",lGhostC);
     SetLocalInt(oArea,"SVRFGHOST103",1);
    }

   if (nGhostD==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"ghostgnome001",lGhostD,FALSE,"ghostgnome104");
     CreateObject(OBJECT_TYPE_CREATURE,"wraithspider001",lGhostD);
     SetLocalInt(oArea,"SVRFGHOST104",1);
    }

   if (nGhostE==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"ghostgnome001",lGhostE,FALSE,"ghostgnome105");
     CreateObject(OBJECT_TYPE_CREATURE,"wraithspider001",lGhostE);
     SetLocalInt(oArea,"SVRFGHOST105",1);
    }

   if (nGhostF==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"ghostgnome001",lGhostF,FALSE,"ghostgnome106");
     CreateObject(OBJECT_TYPE_CREATURE,"wraithspider001",lGhostF);
     SetLocalInt(oArea,"SVRFGHOST106",1);
    }

   if (nGhostG==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"ghostgnome001",lGhostG,FALSE,"ghostgnome107");
     CreateObject(OBJECT_TYPE_CREATURE,"wraithspider001",lGhostG);
     SetLocalInt(oArea,"SVRFGHOST107",1);
    }

   if (nGhostH==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"ghostgnome001",lGhostH,FALSE,"ghostgnome108");
     CreateObject(OBJECT_TYPE_CREATURE,"wraithspider001",lGhostH);
     SetLocalInt(oArea,"SVRFGHOST108",1);
    }

   if (nGhostI==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"ghostgnome001",lGhostI,FALSE,"ghostgnome109");
     CreateObject(OBJECT_TYPE_CREATURE,"wraithspider001",lGhostI);
     SetLocalInt(oArea,"SVRFGHOST109",1);
    }

   if (nGhostJ==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"ghostgnome001",lGhostJ,FALSE,"ghostgnome110");
     CreateObject(OBJECT_TYPE_CREATURE,"wraithspider001",lGhostJ);
     SetLocalInt(oArea,"SVRFGHOST110",1);
    }


 ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
