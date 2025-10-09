int StartingConditional()
{
 object oEnc=GetObjectByTag("enc_knmrat001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetEncounterActive(oEnc))
  return FALSE;

 if (nDone==TRUE)
  return FALSE;

 return TRUE;
}
