void main()
{
 int nSpell=GetLastSpell();
 object oPC=GetLastSpellCaster();
 int nXP=125;
 int nDone=GetLocalInt(OBJECT_SELF,"PCTALK");
 location lSpwn=GetLocation(GetObjectByTag("wp_narcneen002"));
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);

 if (!GetIsPC(oPC))
  {
   nXP=0;
  }

 if (nDone==2)
  {
   SpeakString("The energy contained by the crystal appears to have been expended. Further spells do nothing.");
  }

 else if (nSpell==SPELL_MELFS_ACID_ARROW || nSpell==SPELL_MESTILS_ACID_BREATH || nSpell==SPELL_GREATER_SHADOW_CONJURATION_ACID_ARROW
     || nSpell==SPELL_ACID_FOG || nSpell==SPELL_CLOUDKILL)
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwn);
   CreateObject(OBJECT_TYPE_ITEM,"acidrod001",lSpwn,TRUE);
   SpeakString("Casting this spell on the device causes an item to materialze nearby.");
   GiveXPToCreature(oPC,nXP);
   PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }

 else if (nSpell==SPELL_ICE_DAGGER || nSpell==SPELL_ICE_STORM || nSpell==SPELL_CONE_OF_COLD
           || nSpell==SPELL_SHADES_CONE_OF_COLD)

  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwn);
   CreateObject(OBJECT_TYPE_ITEM,"icestaff001",lSpwn,TRUE);
   SpeakString("Casting this spell on the device causes an item to materialze nearby.");
   GiveXPToCreature(oPC,nXP);
   PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }

 else if (nSpell==SPELL_GEDLEES_ELECTRIC_LOOP || nSpell==SPELL_LIGHTNING_BOLT || nSpell==SPELL_SCINTILLATING_SPHERE
          || nSpell==SPELL_BALL_LIGHTNING || nSpell==SPELL_CHAIN_LIGHTNING ||nSpell==SPELL_CALL_LIGHTNING)
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwn);
   CreateObject(OBJECT_TYPE_ITEM,"thunderrod001",lSpwn,TRUE);
   SpeakString("Casting this spell on the device causes an item to materialze nearby.");
   GiveXPToCreature(oPC,nXP);
   PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }

 else if (nSpell==SPELL_BURNING_HANDS || nSpell==SPELL_COMBUST || nSpell==SPELL_FIREBALL || nSpell==SPELL_FLAME_ARROW
     || nSpell==SPELL_WALL_OF_FIRE || nSpell==SPELL_FIREBRAND || nSpell==SPELL_DELAYED_BLAST_FIREBALL
     || nSpell==SPELL_INCENDIARY_CLOUD || nSpell==SPELL_METEOR_SWARM || nSpell==SPELL_FLAME_LASH || nSpell==SPELL_INFERNO
     || nSpell==SPELL_FLAME_STRIKE || nSpell==SPELL_FIRE_STORM || nSpell==SPELL_SHADES_FIREBALL || nSpell==SPELL_SHADES_WALL_OF_FIRE)
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwn);
   CreateObject(OBJECT_TYPE_ITEM,"firestaff001",lSpwn,TRUE);
   SpeakString("Casting this spell on the device causes an item to materialze nearby.");
   GiveXPToCreature(oPC,nXP);
   PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }

 else
  SpeakString("Perhaps you should try another spell, as this one seems to have no effect.");
}
