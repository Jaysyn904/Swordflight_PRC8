void SpawnVampire()
{
 if(GetLocalInt(OBJECT_SELF,"HAS_VAMPIRE") == 1)
  {
   object oWP=GetNearestObjectByTag("wp_vmprspwn001");
   effect eVis=EffectVisualEffect(VFX_IMP_HARM);
   string sID=GetStringRight(GetTag(OBJECT_SELF),3);

   if (sID=="101")
    {
     CreateObject(OBJECT_TYPE_CREATURE,"vampirexerx001",GetLocation(oWP),FALSE,"vampirexerx"+sID);
    }

   else if (sID=="102")
    {
     CreateObject(OBJECT_TYPE_CREATURE,"vampirexerx002",GetLocation(oWP),FALSE,"vampirexerx"+sID);
    }

   else
    {
     CreateObject(OBJECT_TYPE_CREATURE,"vampirexerx002",GetLocation(oWP),FALSE,"vampirexerx"+sID);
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
   DelayCommand(120.0,SpawnVampire()); //80.0
  }
}
