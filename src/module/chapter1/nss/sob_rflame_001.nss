//script for Flame Portal in Ruins
void main()
{
 object oUsed=GetLastUsedBy();
 effect eJump=EffectVisualEffect(VFX_IMP_FLAME_S);

 if (GetIsPC(oUsed))
  {
   SpeakOneLinerConversation();
  }

 else if (GetTag(oUsed)=="ruinfireelem001")
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eJump,oUsed);
   AssignCommand(oUsed,SetIsDestroyable(TRUE,FALSE,FALSE));
   DestroyObject(oUsed);
  }
}
