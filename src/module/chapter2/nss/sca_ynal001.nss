void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 object oJump=GetObjectByTag("wp_zatlab101");
 effect eJump=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
 //location lReturn=GetLocation(oPC);

 //SetLocalLocation(GetModule(),"ZATRETURN",lReturn);
 ActionCastFakeSpellAtObject(SPELL_MAGE_ARMOR,oSelf);
 DelayCommand(1.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,eJump,oSelf));
 DelayCommand(1.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,eJump,oPC));
 DelayCommand(2.0,AssignCommand(oPC,JumpToObject(oJump)));
 SetPlotFlag(oSelf,FALSE);
 DestroyObject(oSelf,5.0);
}
