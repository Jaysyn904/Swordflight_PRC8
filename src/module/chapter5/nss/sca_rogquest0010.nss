void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("dr_rogquest012");
 object oDevice=GetObjectByTag("pl_rogquest004");
 effect eBeam=EffectBeam(VFX_BEAM_ODD,oDevice,BODY_NODE_CHEST);

 AssignCommand(oDevice,PlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
 DelayCommand(1.0,ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oDoor,2.0));
 GiveXPToCreature(oPC,15);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalInt(oDoor,"WARDDONE",TRUE);
}
