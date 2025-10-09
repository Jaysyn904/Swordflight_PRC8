//Modified elements from "x0_d1_henchspell" - should allow henchman to cast healing spells properly
#include "X0_INC_HENAI"

void main()
{
 object oPC=GetPCSpeaker();
 object oTarget=GetLocalObject(OBJECT_SELF,"Henchman_Spell_Target");
 int nSpell=GetLocalInt(OBJECT_SELF, "Deekin_Spell_Cast");

 ClearAllActions();
 SetAssociateState(NW_ASC_IS_BUSY, TRUE);

 if ((nSpell > 0) && (GetIsObjectValid(oTarget)))
  {
   ClearAllActions();
   ActionCastSpellAtObject(nSpell,oTarget);
   ActionDoCommand(SetLocalInt(OBJECT_SELF,"Deekin_Spell_Cast",0));
   ActionDoCommand(SetLocalObject(OBJECT_SELF,"Henchman_Spell_Target",OBJECT_INVALID));
  }

 else
  PlayVoiceChat(VOICE_CHAT_CUSS);

 ActionDoCommand(SetAssociateState(NW_ASC_IS_BUSY,FALSE));
}
