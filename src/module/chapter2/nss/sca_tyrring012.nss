void main()
{
 object oPC=GetPCSpeaker();
 object oPort=GetObjectByTag("wp_htombport002");
 effect eJump=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
 location lReturn=GetLocation(oPC);
 location lPort=GetLocation(oPort);

 SetLocalLocation(GetModule(),"TEMPLEJUMP",lReturn);
 SetMapPinEnabled(oPort,1);
 CreateObject(OBJECT_TYPE_PLACEABLE,"htombport001",lPort);
 ActionCastFakeSpellAtObject(SPELL_TRUE_STRIKE,OBJECT_SELF);
 ActionCastFakeSpellAtObject(SPELL_MAGE_ARMOR,oPC);
 DelayCommand(2.0,AssignCommand(oPC,JumpToLocation(lPort)));
}
