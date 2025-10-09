void main()
{
 int nSpell=GetLastSpell();
 object oPC=GetLastSpellCaster();
 object oPanel=GetNearestObjectByTag("pl_golemdf001");
 int nSet=GetLocalInt(OBJECT_SELF,"SET");
 int nCount=GetLocalInt(oPanel,"SETCOUNT");
 object oGol=GetObjectByTag("golemdf002");
 effect eBeam=EffectBeam(VFX_BEAM_DISINTEGRATE,OBJECT_SELF,BODY_NODE_CHEST);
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

 //SPELL_ACID_SPLASH ||
 if (nSpell==SPELL_MELFS_ACID_ARROW || nSpell==SPELL_MESTILS_ACID_BREATH
     || nSpell==SPELL_GREATER_SHADOW_CONJURATION_ACID_ARROW || nSpell==SPELL_ACID_FOG || nSpell==SPELL_CLOUDKILL)
     //|| nSpell==SPELL_STORM_OF_VENGEANCE)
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
