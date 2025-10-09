void main()
{
 int nUser=GetUserDefinedEventNumber();
 //int nDone=GetLocalInt(OBJECT_SELF,"SIGNALDONE");
 object oTriggerA=GetObjectByTag("tg_ghoulspwn001");
 object oTriggerB=GetObjectByTag("tg_ghoulspwn002");
 int nDoneA=GetLocalInt(oTriggerA,"SIGNALDONE");
 int nDoneB=GetLocalInt(oTriggerB,"SIGNALDONE");
 object oCorpseA=GetObjectByTag("pl_corpse101");
 object oCorpseB=GetObjectByTag("pl_corpse102");
 object oCorpseC=GetObjectByTag("pl_corpse103");
 object oCorpseD=GetObjectByTag("pl_corpse104");
 object oCorpseE=GetObjectByTag("pl_corpse105");
 object oCorpseF=GetObjectByTag("pl_corpse106");
 object oCorpseG=GetObjectByTag("pl_corpse107");
 object oCorpseH=GetObjectByTag("pl_corpse108");
 object oCorpseI=GetObjectByTag("pl_corpse109");
 object oCorpseJ=GetObjectByTag("pl_corpse110");
 object oCorpseK=GetObjectByTag("pl_corpse111");
 object oCorpseL=GetObjectByTag("pl_corpse112");
 //2nd Ambush
 object oCorpseM=GetObjectByTag("pl_corpse113");
 object oCorpseN=GetObjectByTag("pl_corpse114");
 object oCorpseO=GetObjectByTag("pl_corpse115");
 object oCorpseP=GetObjectByTag("pl_corpse116");
 object oCorpseQ=GetObjectByTag("pl_corpse117");
 object oCorpseR=GetObjectByTag("pl_corpse118");
 object oCorpseS=GetObjectByTag("pl_corpse119");
 object oCorpseT=GetObjectByTag("pl_corpse120");
 object oCorpseU=GetObjectByTag("pl_corpse121");
 object oCorpseV=GetObjectByTag("pl_corpse122");

//if (nDone==TRUE)
  //return;

 if (nUser==150 && nDoneA==FALSE)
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
   SignalEvent(oCorpseL,EventUserDefined(100));
   SetLocalInt(oTriggerA,"SIGNALDONE",TRUE);
  }

 if (nUser==160 && nDoneB==FALSE)
  {
   SignalEvent(oCorpseM,EventUserDefined(100));
   SignalEvent(oCorpseN,EventUserDefined(100));
   SignalEvent(oCorpseO,EventUserDefined(100));
   SignalEvent(oCorpseP,EventUserDefined(100));
   SignalEvent(oCorpseQ,EventUserDefined(100));
   SignalEvent(oCorpseR,EventUserDefined(100));
   SignalEvent(oCorpseS,EventUserDefined(100));
   SignalEvent(oCorpseT,EventUserDefined(100));
   SignalEvent(oCorpseU,EventUserDefined(100));
   SignalEvent(oCorpseV,EventUserDefined(100));
   SetLocalInt(oTriggerB,"SIGNALDONE",TRUE);  }
}
