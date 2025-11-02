void main()
{
 object oSelf=OBJECT_SELF;
 string sID=GetStringRight(GetTag(oSelf),3);
 object oProtector=GetObjectByTag("pl_protector"+sID);
 effect eBeam=EffectBeam(VFX_BEAM_ODD,oProtector,BODY_NODE_CHEST);
 effect eVis=EffectVisualEffect(VFX_DUR_GLOBE_MINOR);
 object oPC=GetLastSpellCaster();
 int nAsc=GetAssociateType(oPC);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (GetPlotFlag(oSelf)==TRUE)
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oSelf,2.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oSelf,2.0);

   if (GetIsPC(oPC))
    {
     AssignCommand(oPC,SpeakString("No effect!"));
     FloatingTextStringOnCreature("Your spells have no effect. It appears the other pedestal is somehow protecting this one.",oPC);
    }
   }
}
