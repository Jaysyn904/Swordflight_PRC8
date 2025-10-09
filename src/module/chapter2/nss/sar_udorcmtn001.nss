void main()
{
 object oPC=GetFirstPC();
 int nUser=GetUserDefinedEventNumber();
 object oSpwnA=GetObjectByTag("wp_mmorcspwn001");
 object oSpwnB=GetObjectByTag("wp_mmorcspwn001");
 object oSpwnC=GetObjectByTag("wp_mmorcspwn001");
 object oSpwnD=GetObjectByTag("wp_mmorcspwn001");
 object oSpwnE=GetObjectByTag("wp_mmogrespwn001");

 if (nUser==100)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"blzorc001",GetLocation(oSpwnA));
   CreateObject(OBJECT_TYPE_CREATURE,"blzorc003",GetLocation(oSpwnB));
   CreateObject(OBJECT_TYPE_CREATURE,"blzorc003",GetLocation(oSpwnC));
   CreateObject(OBJECT_TYPE_CREATURE,"blzorc001",GetLocation(oSpwnD));
   CreateObject(OBJECT_TYPE_CREATURE,"ogre001",GetLocation(oSpwnE));
   CreateObject(OBJECT_TYPE_CREATURE,"blzorc002",GetLocation(oSpwnA));
   CreateObject(OBJECT_TYPE_CREATURE,"blzorc004",GetLocation(oSpwnB));
   CreateObject(OBJECT_TYPE_CREATURE,"blzorc005",GetLocation(oSpwnC));
   CreateObject(OBJECT_TYPE_CREATURE,"blzorc002",GetLocation(oSpwnD));
   CreateObject(OBJECT_TYPE_CREATURE,"ogre002",GetLocation(oSpwnE));
   FloatingTextStringOnCreature("Hearing the commotion you have caused, a detachment arrives from the main orc army to investigate.",oPC);
  }
}
