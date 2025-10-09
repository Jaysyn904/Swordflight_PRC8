void SpawnVampire()
{
 if(GetLocalInt(OBJECT_SELF,"HAS_VAMPIRE") == 1)
  {
   object oWP=GetNearestObjectByTag("wp_vmprspwn001");
   effect eVis=EffectVisualEffect(VFX_IMP_HARM);
   string sID=GetStringRight(GetTag(OBJECT_SELF),3);
   object oArea=GetArea(OBJECT_SELF);
   string sArea=GetTag(oArea);

   if (sArea=="ar_udvmpr001")
    {
     CreateObject(OBJECT_TYPE_CREATURE,"vampiremf001",GetLocation(oWP),FALSE,"vampiremf"+sID);
    }

   else if (GetStringLeft(sArea,10)=="ar_vehlarr")
    {
     CreateObject(OBJECT_TYPE_CREATURE,"vampirewolf001",GetLocation(oWP),FALSE,"vampirewolf"+sID);
    }

   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(oWP));
   SetLocalInt(OBJECT_SELF,"HAS_VAMPIRE",0);
  }
}

void main()
{
 int nEvent = GetUserDefinedEventNumber();

 if(nEvent==100)
  {
   DelayCommand(5.0,SetLocalInt(OBJECT_SELF,"HAS_VAMPIRE",1));
   DelayCommand(150.0,SpawnVampire()); //80.0, 120.0
  }
}
