void main()
{
 object oPC=GetPCSpeaker();
 object oSpwn=GetObjectByTag("wp_tyrtspwn001");
 location lSpwn=GetLocation(oSpwn);
 effect eSpwn=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 object oMpht=GetObjectByTag("xairmpht001");
 int nXP=GetJournalQuestExperience("j_radazal");

 ActionPauseConversation();
 ActionWait(1.0);
 ActionCastFakeSpellAtLocation(SPELL_DISMISSAL,lSpwn);
 DestroyObject(oMpht,2.5);
 DelayCommand(2.5,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpwn,lSpwn));
 GiveXPToCreature(oPC,nXP/2);
 SetLocalInt(GetModule(),"HAMADTOLD1",2);
 DelayCommand(4.0,ActionResumeConversation());
}
