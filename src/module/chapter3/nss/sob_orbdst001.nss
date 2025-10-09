void main()
{
 object oPC=GetFirstPC();
 object oArea=GetArea(OBJECT_SELF);
 int nKill=GetLocalInt(oArea,"ORBSTATUS")+1;
 object oPort=GetNearestObjectByTag("pl_swrport001");
 object oEnc=GetNearestObjectByTag("enc_elem202");

 if (nKill==3)
  {
   SetEncounterActive(FALSE,oEnc);
   SetEncounterSpawnsCurrent(8,oEnc);
   DestroyObject(oPort);
   SendMessageToPC(oPC,"You have shut down the portal.");
   GiveXPToCreature(oPC,150);
  }

 else
  {
   SendMessageToPC(oPC,"One orb has been destroyed.");
   SetLocalInt(oArea,"ORBSTATUS",nKill);
  }
}
