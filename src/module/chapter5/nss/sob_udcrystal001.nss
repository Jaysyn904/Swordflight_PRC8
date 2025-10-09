void main()
{
 int nEvent=GetUserDefinedEventNumber();
 object oPC=GetFirstPC();
 object oPort=GetObjectByTag("wp_arcquest001");
 location lPort=GetLocation(oPort);
 object oOrbA=OBJECT_SELF;
 object oOrbB=GetObjectByTag("pl_arcquest003");
 effect eBeamA=EffectBeam(VFX_BEAM_ODD,oOrbA,BODY_NODE_CHEST);
 effect eBeamB=EffectBeam(VFX_BEAM_ODD,oOrbB,BODY_NODE_CHEST);

 if (nEvent==100)
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeamA,oPort,2.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeamB,oPort,2.0);
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_portal001",lPort);
   FloatingTextStringOnCreature("A portal has been opened.",oPC);
   GiveXPToCreature(oPC,100);
  }
}
