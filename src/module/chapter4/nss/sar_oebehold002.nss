void main()
{
 object oBeamerA=GetObjectByTag("pl_beholdbeam001");
 object oBeamerB=GetObjectByTag("pl_beholdbeam002");
 object oBeamerC=GetObjectByTag("pl_beholdbeam003");
 object oBeamerD=GetObjectByTag("pl_beholdbeam004");
 object oBeamerE=GetObjectByTag("pl_beholdbeam005");
 object oBeamerF=GetObjectByTag("pl_beholdbeam006");
 effect eBeamA=SupernaturalEffect(EffectBeam(VFX_BEAM_ODD,oBeamerA,BODY_NODE_CHEST));
 effect eBeamC=SupernaturalEffect(EffectBeam(VFX_BEAM_FIRE_W,oBeamerC,BODY_NODE_CHEST));
 effect eBeamE=SupernaturalEffect(EffectBeam(VFX_BEAM_LIGHTNING,oBeamerE,BODY_NODE_CHEST));
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oPC=GetEnteringObject();
 object oEnc=GetObjectByTag("enc_beholder101");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBeamA,oBeamerB);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBeamC,oBeamerD);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBeamE,oBeamerF);
 SetEncounterActive(TRUE,oEnc);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
