void SpawnAllies()
 {
  if (GetLocalInt(OBJECT_SELF,"HAS_VAMPIRE") != 1)
   return;

  effect eSpwn=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
  object oWPa=GetObjectByTag("wp_vmprallyspwn001");
  object oWPb=GetObjectByTag("wp_vmprallyspwn002");
  location lWPa=GetLocation(oWPa);
  location lWPb=GetLocation(oWPb);
  int nRnd=Random(14)+1;
  string sAllyA;
  string sAllyB;

  switch (nRnd)
   {
    case 1:
    sAllyA="vrock001";
    sAllyB="vrock001";
    break;

    case 2:
    sAllyA="vrock001";
    sAllyB="airelem003";
    break;

    case 3:
    sAllyA="airelem003";
    sAllyB="vrock001";
    break;

    case 4:
    sAllyA="airelem003";
    sAllyB="airelem003";
    break;

    case 5:
    sAllyA="elemwater003";
    sAllyB="airelem003";
    break;

    case 6:
    sAllyA="airelem003";
    sAllyB="elemwater003";
    break;

    case 7:
    sAllyA="elemwater003";
    sAllyB="vrock001";
    break;

    case 8:
    sAllyA="vrock001";
    sAllyB="elemwater003";
    break;

    case 9:
    sAllyA="vrock001";
    sAllyB="succubus001";
    break;

    case 10:
    sAllyA="airelem003";
    sAllyB="succubus001";
    break;

    case 11:
    sAllyA="elemwater003";
    sAllyB="succubus001";
    break;

    case 12:
    sAllyA="succubus001";
    sAllyB="vrock001";
    break;

    case 13:
    sAllyA="succubus001";
    sAllyB="airelem003";
    break;

    case 14:
    sAllyA="succubus001";
    sAllyB="elemwater003";
    break;
   }

  CreateObject(OBJECT_TYPE_CREATURE,sAllyA,lWPa);
  ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpwn,lWPa);
  CreateObject(OBJECT_TYPE_CREATURE,sAllyB,lWPb);
  ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpwn,lWPb);
 }

void SpawnVampire()
{
 if(GetLocalInt(OBJECT_SELF,"HAS_VAMPIRE") == 1)
  {
   object oWP=GetNearestObjectByTag("wp_vmprspwn001");
   effect eVis=EffectVisualEffect(VFX_IMP_HARM);
   string sID=GetStringRight(GetTag(OBJECT_SELF),3);

   if (sID=="107")
    {
     CreateObject(OBJECT_TYPE_CREATURE,"vmprmage001",GetLocation(oWP),FALSE,"vmprmage"+sID);
     SpawnAllies();
    }

   else
    {
     CreateObject(OBJECT_TYPE_CREATURE,"vmprmonk001",GetLocation(oWP),FALSE,"vmprmonk"+sID);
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
