void main()
{
 int nSpell=GetLastSpell();
 object oPC=GetLastSpellCaster();
 object oPanel=GetNearestObjectByTag("pl_golemdf001");
 int nSet=GetLocalInt(OBJECT_SELF,"SET");
 int nCount=GetLocalInt(oPanel,"SETCOUNT");
 object oGol=GetObjectByTag("golemdf002");
 effect eBeam=EffectBeam(VFX_BEAM_COLD,OBJECT_SELF,BODY_NODE_CHEST);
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

 //nSpell==SPELL_RAY_OF_FROST||
 if (nSpell==SPELL_ICE_DAGGER || nSpell==SPELL_ICE_STORM
     || nSpell==SPELL_CONE_OF_COLD || nSpell==SPELL_SHADES_CONE_OF_COLD)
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
