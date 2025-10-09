void main()
{
 object oPC=GetEnteringObject();
 object oFall=GetObjectByTag("wp_riverfall001");
 int nCount=GetLocalInt(OBJECT_SELF,"COUNT")+1;
 effect eDamage=EffectDamage(d6(3),DAMAGE_TYPE_BLUDGEONING);
 int nXP=20;

 if (!GetIsPC(oPC))
  return;

 if (ReflexSave(oPC,20)==0)
  {
   BlackScreen(oPC);
   AssignCommand(oPC,JumpToObject(oFall));
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
   AssignCommand(oPC,PlaySound("as_na_splash1"));
   PlayVoiceChat(VOICE_CHAT_CUSS,oPC);
   FadeFromBlack(oPC,FADE_SPEED_SLOW);
   AssignCommand(oPC,SpeakString("The footing is treacherous, and causes you to fall into the river! You wash up here."));
  }

 else
  {
   AssignCommand(oPC,SpeakString("The footing here is treacherous, but you succeed in keeping your balance."));

   if (nCount==1)
    {
     GiveXPToCreature(oPC,nXP);
     SetLocalInt(OBJECT_SELF,"COUNT",nCount);
    }

   else if (nCount==2)
    {
     GiveXPToCreature(oPC,nXP/2);
     SetLocalInt(OBJECT_SELF,"COUNT",nCount);
    }

   else if (nCount==3)
    {
     GiveXPToCreature(oPC,nXP/4);
     SetLocalInt(OBJECT_SELF,"COUNT",nCount);
    }
  }
}
