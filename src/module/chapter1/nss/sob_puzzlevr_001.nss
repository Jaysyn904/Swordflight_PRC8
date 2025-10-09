void main()
{
 object oPC=GetLastUsedBy();
 object oDoor=GetNearestObjectByTag("ruindoor103");
 object oPurpleA=GetNearestObjectByTag("puzzlestatue001");
 object oPurpleB=GetNearestObjectByTag("puzzlestatue004");
 object oGreen=GetNearestObjectByTag("puzzlestatue002");
 object oOrange=GetNearestObjectByTag("puzzlestatue003");
 int nPAR=GetLocalInt(oPurpleA,"RIGHT");
 int nPAL=GetLocalInt(oPurpleA,"LEFT");
 int nPBR=GetLocalInt(oPurpleB,"RIGHT");
 int nPBL=GetLocalInt(oPurpleB,"LEFT");
 int nGR=GetLocalInt(oGreen,"RIGHT");
 int nGL=GetLocalInt(oGreen,"LEFT");
 int nOR=GetLocalInt(oOrange,"RIGHT");
 int nOL=GetLocalInt(oOrange,"LEFT");
 int nPAtrue=0;
 int nPBtrue=0;
 int nGtrue=0;
 int nOtrue=0;
 effect eMagicA=EffectLinkEffects(EffectDamage(d3()),EffectBeam(VFX_BEAM_ODD,oPurpleA,BODY_NODE_CHEST));
 effect eMagicB=EffectLinkEffects(EffectDamage(d3()),EffectBeam(VFX_BEAM_ODD,oPurpleB,BODY_NODE_CHEST));
 effect eAcid=EffectLinkEffects(EffectDamage(d3(),DAMAGE_TYPE_ACID),EffectBeam(VFX_BEAM_FIRE_W,oGreen,BODY_NODE_CHEST));
 effect eFire=EffectLinkEffects(EffectDamage(d3(),DAMAGE_TYPE_FIRE),EffectBeam(VFX_BEAM_FIRE,oOrange,BODY_NODE_CHEST));
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);

 if (nGL==1 && nOR==2)
  {
   nPAtrue=1;
  }

 if (nGL==2 && nOR==1)
  {
   nPAtrue=1;
  }

 if (nGR==1 && nOL==2)
  {
   nPBtrue=1;
  }

 if (nGR==2 && nOL==1)
  {
   nPBtrue=1;
  }

 if (nPBL==1 && nPAR==3)
  {
   nGtrue=1;
  }

 if (nPBL==3 && nPAR==1)
  {
   nGtrue=1;
  }

 if (nPBR==2 && nPAL==3)
  {
   nOtrue=1;
  }

 if (nPBR==3 && nPAL==2)
  {
   nOtrue=1;
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);

 if (nPAtrue+nPBtrue+nGtrue+nOtrue==4 && GetLocalInt(OBJECT_SELF,"ONCEDONE")==FALSE)
  {
   SetLocked(oDoor,FALSE);
   AssignCommand(oDoor,PlaySound("gui_picklockopen"));
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   //AssignCommand(oDoor,ActionOpenDoor(oDoor));
   FloatingTextStringOnCreature("You hear a click as the door unlocks. You have solved the puzzle.",oPC);
   GiveXPToCreature(oPC,200);
   SetLocalInt(oPurpleA,"PCTALK",1);
   SetLocalInt(oPurpleB,"PCTALK",1);
   SetLocalInt(oGreen,"PCTALK",1);
   SetLocalInt(oOrange,"PCTALK",1);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eMagicA,oPC,1.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eMagicB,oPC,1.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eAcid,oPC,1.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eFire,oPC,1.0);
   SpeakString("The statues blast you with magical effects. Clearly it is dangerous to operate the lever without knowing what you are doing.");
  }
}
