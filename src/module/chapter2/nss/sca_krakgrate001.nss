void main()
{
 object oPC=GetPCSpeaker();
 int nWeight=GetWeight(oPC);
 int nMod=GetAbilityModifier(ABILITY_STRENGTH,oPC);
 object oJump=GetObjectByTag("wp_swrpoint401");
 object oSpawn=GetObjectByTag("wp_sentryspwn001");
 int nDone=GetLocalInt(GetModule(),"SENTRYSPAWNA");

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
   SetLocalInt(OBJECT_SELF,"PCTALK",1);

   if (nDone==FALSE)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"sahuagin005",GetLocation(oSpawn));
     SetLocalInt(GetModule(),"SENTRYSPAWNA",TRUE);
    }
  }
}
