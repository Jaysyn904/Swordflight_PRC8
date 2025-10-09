void main()
{
 object oPC=GetPCSpeaker();
 int nWeight=GetWeight(oPC);
 int nMod=GetAbilityModifier(ABILITY_STRENGTH,oPC);
 object oJump=GetObjectByTag("wp_taverngrate001");

 if (nMod < 1)
  {
   nMod=1;
  }

 if (nWeight > (200 * nMod))
  {
   ActionPauseConversation();
   SpeakString("You are carrying too much weight to proceed.");
  }

 else
  {
   AssignCommand(oPC,JumpToObject(oJump));
   //FadeFromBlack(oPC);
  }
}
