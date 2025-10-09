void main()
{
 object oPC=GetLastUsedBy();
 location lSelf=GetLocation(OBJECT_SELF);
 effect eVis;
 int nCount=GetLocalInt(OBJECT_SELF,"USECOUNT")+1;
 int nRnd=Random(3)+1;

 switch (nRnd)
  {
   case 1:
   eVis=EffectVisualEffect(VFX_FNF_LOS_NORMAL_20);
   break;

   case 2:
   eVis=EffectVisualEffect(VFX_FNF_SOUND_BURST);
   break;

   case 3:
   eVis=EffectVisualEffect(VFX_FNF_MASS_MIND_AFFECTING);
   break;
  }

 if (nCount < 6)
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   SpeakString("Operating the lever causes some sort of release of magical energy, but it appears to do nothing practical. It appears that with the passage of time this lever has ceased to do whatever it was meant to.");
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SetLocalInt(OBJECT_SELF,"USECOUNT",nCount);

   if (nCount==1)
     GiveXPToCreature(oPC,25);
  }

 else
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SpeakString("Operating the lever now no longer appears to do anything. The magical energies it once contained have apparently been expended.");
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);

   if (nCount==6)
    {
     GiveXPToCreature(oPC,50);
     SetLocalInt(OBJECT_SELF,"USECOUNT",nCount);
    }
  }
}
