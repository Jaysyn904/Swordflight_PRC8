void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oCorpseA=GetObjectByTag("wightspwner201");
 object oCorpseB=GetObjectByTag("wightspwner202");
 object oCorpseC=GetObjectByTag("wightspwner203");
 object oCorpseD=GetObjectByTag("wightspwner204");

 if (nUser==150)
  {
   SignalEvent(oCorpseA,EventUserDefined(100));
   SignalEvent(oCorpseB,EventUserDefined(100));
   SignalEvent(oCorpseC,EventUserDefined(100));
   SignalEvent(oCorpseD,EventUserDefined(100));
  }
}
