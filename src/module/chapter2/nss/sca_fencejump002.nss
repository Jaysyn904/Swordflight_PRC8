#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oJump=GetObjectByTag("wp_fencejump"+sID);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 effect eHit=EffectDamage(d4(2),DAMAGE_TYPE_PIERCING);

 FullJump(oPC,GetLocation(oJump));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
 DelayCommand(0.5,FloatingTextStringOnCreature("You have reached the other side, but not without injury.",oPC));

 if (nDone==FALSE)
  {
   DelayCommand(0.5,PlayVoiceChat(VOICE_CHAT_CUSS,oPC));
   GiveXPToCreature(oPC,25);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
