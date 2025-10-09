void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oCorpseA=GetObjectByTag("wightspwner101");
 object oCorpseB=GetObjectByTag("wightspwner102");
 object oCorpseC=GetObjectByTag("wightspwner103");
 object oCorpseD=GetObjectByTag("wightspwner104");
 object oCorpseE=GetObjectByTag("wightspwner105");
 object oCorpseF=GetObjectByTag("wightspwner106");

 if (nUser==150)
  {
   SignalEvent(oCorpseA,EventUserDefined(100));
   SignalEvent(oCorpseB,EventUserDefined(100));
   SignalEvent(oCorpseC,EventUserDefined(100));
   SignalEvent(oCorpseD,EventUserDefined(100));
   SignalEvent(oCorpseE,EventUserDefined(100));
   SignalEvent(oCorpseF,EventUserDefined(100));
  }
}
