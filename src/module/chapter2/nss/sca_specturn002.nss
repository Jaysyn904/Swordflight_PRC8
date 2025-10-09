void main()
{
 object oPC=GetPCSpeaker();
 location lPC=GetLocation(oPC);
 effect eTurn=EffectVisualEffect(VFX_FNF_LOS_HOLY_30);
 object oGhostA=GetObjectByTag("spectreht101");
 object oGhostB=GetObjectByTag("spectreht102");
 object oGhostC=GetObjectByTag("spectreht103");
 object oGhostD=GetObjectByTag("spectreht104");
 object oGhostE=GetObjectByTag("spectreht105");
 object oGhostF=GetObjectByTag("spectreht106");

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eTurn,lPC);
 AssignCommand(oPC,ActionPlayAnimation(ANIMATION_FIREFORGET_VICTORY2,1.0,3.0));
 DecrementRemainingFeatUses(oPC,FEAT_TURN_UNDEAD);
 GiveXPToCreature(oPC,200);
 AssignCommand(oGhostA,SpeakString("We are free! Thank you."));
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
 DestroyObject(OBJECT_SELF,2.0);
 DestroyObject(oGhostA,3.0);
 DestroyObject(oGhostB,3.0);
 DestroyObject(oGhostC,3.0);
 DestroyObject(oGhostD,3.0);
 DestroyObject(oGhostE,3.0);
 DestroyObject(oGhostF,3.0);
}
