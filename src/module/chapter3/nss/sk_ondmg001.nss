//Slightly modified version of "sh_devimmunity" created by ShaDoOoW
//Makes monster immune to Devastating Critcial, Death Magic and Paralysis while still vulnerable to ordinary crits & Sneak Attack
//To use, set Monster to Immortal and place this script in OnDamaged slot

void main()
{
 object oSelf=OBJECT_SELF;
 int nHP=GetCurrentHitPoints(oSelf);

 if(nHP==1 && GetTotalDamageDealt() > 0)
  {
   SetImmortal(oSelf,FALSE);
   AssignCommand(GetLastDamager(oSelf),ApplyEffectToObject(DURATION_TYPE_INSTANT,SupernaturalEffect(EffectDeath()),oSelf));
   //AssignCommand(GetLastDamager(oSelf),ApplyEffectToObject(DURATION_TYPE_INSTANT,SupernaturalEffect(EffectDamage(nHP+10,DAMAGE_TYPE_DIVINE)),oSelf));
   //AssignCommand(GetLastDamager(oSelf),ApplyEffectToObject(DURATION_TYPE_INSTANT,SupernaturalEffect(EffectDamage(nHP+10,DAMAGE_TYPE_MAGICAL)),oSelf));
  }

 else
  {
  ExecuteScript("nw_c2_default6",oSelf);
  }
}
