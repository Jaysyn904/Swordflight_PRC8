void main()
{
 int nEvent = GetUserDefinedEventNumber();
 object oPC=GetFirstPC();
 effect eVis=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
 object oJump=GetObjectByTag("wp_valkpt006");
 location lZapA=GetLocation(GetObjectByTag("wp_vlightning001"));
 location lZapB=GetLocation(GetObjectByTag("wp_vlightning002"));
 location lZapC=GetLocation(GetObjectByTag("wp_vlightning003"));
 location lZapD=GetLocation(GetObjectByTag("wp_vlightning004"));
 location lZapE=GetLocation(GetObjectByTag("wp_vlightning005"));
 location lZapF=GetLocation(GetObjectByTag("wp_vlightning006"));
 location lZapG=GetLocation(GetObjectByTag("wp_vlightning007"));
 location lZapH=GetLocation(GetObjectByTag("wp_vlightning008"));
 location lZapI=GetLocation(GetObjectByTag("wp_vlightning009"));
 location lZapJ=GetLocation(GetObjectByTag("wp_vlightning010"));


 if(nEvent==100)
  {
   SpeakString("I don't really want to bother killing every last one of you, it's taking too long.");
   DelayCommand(4.0,SpeakString("As the lightning is mine to command, I shall just blast your ship apart and leave you all to drown."));
   DelayCommand(7.0,ClearAllActions());
   DelayCommand(7.0,AssignCommand(OBJECT_SELF,ActionCastFakeSpellAtObject(SPELL_CALL_LIGHTNING,oPC)));
   DelayCommand(8.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lZapA));
   DelayCommand(8.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lZapB));
   DelayCommand(8.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lZapC));
   DelayCommand(8.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lZapD));
   DelayCommand(8.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lZapE));
   DelayCommand(8.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lZapF));
   DelayCommand(8.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lZapG));
   DelayCommand(8.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lZapH));
   DelayCommand(8.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lZapI));
   DelayCommand(8.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lZapJ));
   DelayCommand(8.5,AssignCommand(oPC,ClearAllActions()));
   DelayCommand(9.0,AssignCommand(oPC,JumpToObject(oJump)));
   SetLocalFloat(GetModule(),"MAINQUEST",3.4);
  }
}
