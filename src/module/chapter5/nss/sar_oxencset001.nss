void main()
{
 object oPC=GetExitingObject();
 int nCount=GetLocalInt(OBJECT_SELF,"EXITCOUNT");
 int nDone=GetLocalInt(OBJECT_SELF,"SETDONE");
 object oEncA=GetObjectByTag("enc_goblin102");
 object oEncB=GetObjectByTag("enc_werewolf203");
 object oEncC=GetObjectByTag("enc_hunter201");
 int nRnd=Random(7)+1;

 if (nDone==TRUE)
  return;

 if (!GetIsPC(oPC))
  return;

 if (nCount > nRnd)
  {
   SetEncounterActive(TRUE,oEncA);
   SetEncounterActive(TRUE,oEncB);
   SetEncounterActive(TRUE,oEncC);
   SetLocalInt(OBJECT_SELF,"SETDONE",TRUE);
  }

 if (nCount < 8)
  SetLocalInt(OBJECT_SELF,"EXITCOUNT",nCount+2);
}
