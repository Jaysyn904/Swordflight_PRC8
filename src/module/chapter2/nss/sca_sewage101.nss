void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(GetObjectByTag("wp_sewertrap101"));
 //int nCon=GetAbilityScore(oPC,ABILITY_CONSTITUTION);
 int nMod=GetAbilityModifier(ABILITY_CONSTITUTION,oPC);
 int nRnd=d4()+nMod;
 location lDest=GetLocation(GetObjectByTag("wp_sewerescape101"));
 effect eChahit=ExtraordinaryEffect(EffectAbilityDecrease(ABILITY_CHARISMA,3));
 int nRspwn=GetLocalInt(GetModule(),"RESPAWN");
 int nLimit=GetLocalInt(GetModule(),"BASERSPWNLIMIT");

 SetLocalInt(oArea,"RATTRAP",3);
 AddJournalQuestEntry("j_sewertrap",3,oPC);
 GiveXPToCreature(oPC,150);
 AssignCommand(oPC,JumpToLocation(lDest));

 if (nRnd >= 4)
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eChahit,oPC,8640.0);
   FloatingTextStringOnCreature("Success: You successfully navigate the passage and emerge outside the chamber.",oPC);
  }

 else if (nRspwn < nLimit)
  {
   PlayVoiceChat(VOICE_CHAT_DEATH,oPC);
   PopUpDeathGUIPanel(oPC,TRUE,FALSE,0,"Failure: You drown. However, your body does wash up on the far side.");
  }

 else
  {
   PopUpDeathGUIPanel(oPC,FALSE,FALSE,0,"Failure: You drown, dying one time too many.");
  }
}
