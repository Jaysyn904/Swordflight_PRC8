void main()
{
 object oSpwn=GetObjectByTag("wp_tyrtspwn001");
 location lSpwn=GetLocation(oSpwn);
 effect eSpwn=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 object oMpht=GetObjectByTag("xfirempht001");

 ActionPauseConversation();
 ActionWait(1.0);
 ActionCastFakeSpellAtLocation(SPELL_DISMISSAL,lSpwn);
 DestroyObject(oMpht,2.5);
 DelayCommand(2.5,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpwn,lSpwn));
 DelayCommand(4.0,ActionResumeConversation());
}
