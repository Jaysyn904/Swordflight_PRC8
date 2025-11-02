void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 //int nCon=GetAbilityScore(oPC,ABILITY_CONSTITUTION);
 int nMod=GetAbilityModifier(ABILITY_CONSTITUTION,oPC);
 int nRnd=d4()+nMod;
 location lDestA=GetLocation(GetObjectByTag("wp_blockskip102"));
 location lDestB=GetLocation(GetObjectByTag("wp_blockskip101"));
 int nRspwn=GetLocalInt(GetModule(),"RESPAWN");
 int nLimit=GetLocalInt(GetModule(),"BASERSPWNLIMIT");
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 int nReward=nXP-50;

 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 GiveXPToCreature(oPC,nReward);
 AssignCommand(oZar,JumpToLocation(lDestB));
 AssignCommand(oPC,JumpToLocation(lDestA));

 if (nRnd >= 6)
  {
   FloatingTextStringOnCreature("Success: You successfully navigate the waters, swimming through a submerged tunnel and coming out on the other side of the rocks.",oPC);
  }

 else if (nRspwn < nLimit)
  {
   PlayVoiceChat(VOICE_CHAT_DEATH,oPC);
   PopUpDeathGUIPanel(oPC,TRUE,FALSE,0,"Failure: You drown in an attempt to swim through a submerged tunnel. However, your body does wash up on the far side.");
  }

 else
  {
   PopUpDeathGUIPanel(oPC,FALSE,FALSE,0,"Failure: You drown in an attempt to swim through a submerged tunnel, dying one time too many.");
  }
}
