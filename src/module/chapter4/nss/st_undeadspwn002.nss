void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oCorpseA=GetObjectByTag("pl_udspwner101");
 object oCorpseB=GetObjectByTag("pl_udspwner102");
 object oCorpseC=GetObjectByTag("pl_udspwner103");
 object oCorpseD=GetObjectByTag("pl_udspwner104");
 object oCorpseE=GetObjectByTag("pl_udspwner105");
 object oCorpseF=GetObjectByTag("pl_udspwner106");
 object oCorpseG=GetObjectByTag("pl_udspwner107");
 object oCorpseH=GetObjectByTag("pl_udspwner108");
 object oCorpseI=GetObjectByTag("pl_udspwner109");
 object oCorpseJ=GetObjectByTag("pl_udspwner110");
 object oCorpseK=GetObjectByTag("pl_udspwner111");
 location lSpwnA=GetLocation(GetObjectByTag("wp_udspwner101"));
 location lSpwnB=GetLocation(GetObjectByTag("wp_udspwner102"));
 location lSpwnC=GetLocation(GetObjectByTag("wp_udspwner103"));

 if (nUser==150)
  {
   SignalEvent(oCorpseA,EventUserDefined(100));
   SignalEvent(oCorpseB,EventUserDefined(100));
   SignalEvent(oCorpseC,EventUserDefined(100));
   SignalEvent(oCorpseD,EventUserDefined(100));
   SignalEvent(oCorpseE,EventUserDefined(100));
   SignalEvent(oCorpseF,EventUserDefined(100));
   SignalEvent(oCorpseG,EventUserDefined(100));
   SignalEvent(oCorpseH,EventUserDefined(100));
   SignalEvent(oCorpseI,EventUserDefined(100));
   SignalEvent(oCorpseJ,EventUserDefined(100));
   SignalEvent(oCorpseK,EventUserDefined(100));
   CreateObject(OBJECT_TYPE_CREATURE,"wraith002",lSpwnA,TRUE);
   CreateObject(OBJECT_TYPE_CREATURE,"wraith002",lSpwnB,TRUE);
   CreateObject(OBJECT_TYPE_CREATURE,"wraith003",lSpwnC,TRUE);
  }
}
