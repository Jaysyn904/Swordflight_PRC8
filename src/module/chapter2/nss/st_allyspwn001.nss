void SpawnAllies()
 {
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

void main()
{
 object oEnter=GetEnteringObject();
 int nAsc=GetAssociateType(oEnter);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return;

 if (GetIsPC(oEnter) || nAsc != ASSOCIATE_TYPE_NONE)
  {
   SpawnAllies();
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
