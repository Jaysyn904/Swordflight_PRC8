void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("dr_rogquest012");
 object oDevice=GetObjectByTag("pl_rogquest004");
 effect eBeam=EffectBeam(VFX_BEAM_ODD,oDevice,BODY_NODE_CHEST);
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry*10;
 int nReward=150-nPenalty;

 if (nReward < 1)
  nReward=1;

 AssignCommand(oDevice,PlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
 DelayCommand(1.0,ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oDoor,2.0));
 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalInt(oDoor,"WARDDONE",TRUE);
}
