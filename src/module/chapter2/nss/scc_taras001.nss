int StartingConditional()
{
 object oEncA=GetNearestObjectByTag("enc_imp101",OBJECT_SELF,1);
 object oEncB=GetNearestObjectByTag("enc_imp001",OBJECT_SELF,1);
 object oEncC=GetNearestObjectByTag("enc_imp001",OBJECT_SELF,2);
 object oEncD=GetNearestObjectByTag("enc_imp001",OBJECT_SELF,3);
 object oEncE=GetNearestObjectByTag("enc_hellhound001",OBJECT_SELF,1);
 object oEncF=GetNearestObjectByTag("enc_hellhound001",OBJECT_SELF,2);
 object oEncG=GetNearestObjectByTag("enc_hellhound001",OBJECT_SELF,3);

 if (GetEncounterActive(oEncA) || GetEncounterActive (oEncB) || GetEncounterActive(oEncC)
     || GetEncounterActive(oEncD) || GetEncounterActive (oEncE) || GetEncounterActive(oEncF)
     || GetEncounterActive(oEncG))
 return TRUE;

 return FALSE;
}
