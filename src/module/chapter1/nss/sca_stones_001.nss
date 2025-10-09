void main()
{
 object oPC=GetPCSpeaker();
 object oSkel=GetNearestObjectByTag("skelgladiator001");
 object oDrop=GetNearestObjectByTag("stonedrop001");
 location lDrop=GetLocation(oDrop);
 int nAttempts=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nAttempts * 10;
 int nXP=200-nPenalty;

 if (nXP < 100)
  {
   nXP=100;
  }

 BlackScreen(oPC);
 CreateObject(OBJECT_TYPE_PLACEABLE,"stonepile001",lDrop);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(TRUE),oSkel);
 GiveXPToCreature(oPC,nXP);
 DestroyObject(OBJECT_SELF);
 FadeFromBlack(oPC,FADE_SPEED_SLOW);
}
