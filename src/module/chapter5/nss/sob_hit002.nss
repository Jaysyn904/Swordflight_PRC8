void main()
{
 object oSelf=OBJECT_SELF;
 object oArea=GetArea(oSelf);
 string sID=GetStringRight(GetTag(oSelf),3);
 object oProtect;
 effect eVis=EffectVisualEffect(VFX_DUR_GLOBE_MINOR);
 object oPC=GetLastSpellCaster();
 int nAsc=GetAssociateType(oPC);
 int nCount=GetLocalInt(oArea,"TKDLOCK");

 if (nCount < 1)
  oProtect=GetNearestObjectByTag("pl_drgsprotect"+sID,oSelf,d4());

 else if (nCount < 2)
  oProtect=GetNearestObjectByTag("pl_drgsprotect"+sID,oSelf,d3());

 else if (nCount < 3)
  oProtect=GetNearestObjectByTag("pl_drgsprotect"+sID,oSelf,d2());

 else
  oProtect=GetNearestObjectByTag("pl_drgsprotect"+sID);

 effect eBeam=EffectBeam(VFX_BEAM_ODD,oProtect,BODY_NODE_CHEST);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (GetPlotFlag(oSelf)==TRUE)
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oSelf,2.0);
   ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eVis,GetLocation(oSelf),2.0);

   if (GetIsPC(oPC))
    {
     AssignCommand(oPC,SpeakString("No effect!"));
     FloatingTextStringOnCreature("Your spells have no effect. It appears the nearby obelisks are somehow protecting this pillar.",oPC);
    }
   }
}
