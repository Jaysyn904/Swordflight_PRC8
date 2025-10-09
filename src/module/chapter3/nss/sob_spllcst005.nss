void main()
{
 int nSpell=GetLastSpell();
 object oPC=GetLastSpellCaster();
 object oPanel=GetNearestObjectByTag("pl_golemdf001");
 int nSet=GetLocalInt(OBJECT_SELF,"SET");
 int nCount=GetLocalInt(oPanel,"SETCOUNT");
 object oGol=GetObjectByTag("golemdf002");
 effect eBeam=EffectBeam(VFX_BEAM_FIRE,OBJECT_SELF,BODY_NODE_CHEST);
 int nXP=0;

 if (nSet==TRUE)
  {
   SpeakString("You have already activated this device. Nothing more needs to be done with it.");
   return;
  }

 if (GetLocalInt(oPanel,"PCTALK") != 1)
  {
   SpeakString("You should first investigate the panel before attempting to do anything with this device.");
   return;
  }

 if (GetIsPC(oPC))
  {
   nXP=25;
  }

 //SPELL_FLARE ||
 if (nSpell==SPELL_BURNING_HANDS || nSpell==SPELL_COMBUST || nSpell==SPELL_FIREBALL || nSpell==SPELL_FLAME_ARROW
     || nSpell==SPELL_WALL_OF_FIRE || nSpell==SPELL_FIREBRAND || nSpell==SPELL_DELAYED_BLAST_FIREBALL
     || nSpell==SPELL_INCENDIARY_CLOUD || nSpell==SPELL_METEOR_SWARM || nSpell==SPELL_FLAME_LASH || nSpell==SPELL_INFERNO
     || nSpell==SPELL_FLAME_STRIKE || nSpell==SPELL_FIRE_STORM || nSpell==SPELL_SHADES_FIREBALL || nSpell==SPELL_SHADES_WALL_OF_FIRE)
  {
   if (nCount+1==4)
    {
     FloatingTextStringOnCreature("All the devices have fulfilled their function, and the golem can now be activated from the control panel.",oPC);
     SetLocalInt(oPanel,"PCTALK",2);
    }

   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oGol,60.0);
   SetLocalInt(oPanel,"SETCOUNT",nCount+1);
   SetLocalInt(OBJECT_SELF,"SET",TRUE);
   SpeakString("Energy shoots from the device into the golem.");
   GiveXPToCreature(oPC,nXP);
  }

 else
  {
   SpeakString("This spell seems to have no effect on the device. Perhaps you should try something else.");
  }
}
