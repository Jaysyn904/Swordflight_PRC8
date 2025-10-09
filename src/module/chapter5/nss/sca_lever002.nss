void main()
{
 object oPC=GetPCSpeaker();
 int nPrice=GetLocalInt(OBJECT_SELF,"GOLDTAKE");
 int nGold=GetGold(oPC);
 object oMech=GetObjectByTag("pl_reagent001");
 location lMech=GetLocation(oMech);
 int nRgntA=GetLocalInt(oMech,"REAGENTA"); //Fire Beetle Belly
 int nRgntB=GetLocalInt(oMech,"REAGENTB"); //Fairy Dust
 int nRgntC=GetLocalInt(oMech,"REAGENTC"); //Ettercap Gland
 int nRgntD=GetLocalInt(oMech,"REAGENTD"); //Ichor
 int nRgntE=GetLocalInt(oMech,"REAGENTE"); //Fenberry
 int nRgntF=GetLocalInt(oMech,"REAGENTF"); //Basilisk Eye
 int nRgntG=GetLocalInt(oMech,"REAGENTG"); //Gargoyle Skull
 int nRgntH=GetLocalInt(oMech,"REAGENTH"); //Blue Quartz Crystal
 object oRgntA=GetItemPossessedBy(oMech,"NW_IT_MSMLMISC08"); //Fire Beetle Belly
 object oRgntB=GetItemPossessedBy(oMech,"NW_IT_MSMLMISC19"); //Fairy Dust
 object oRgntC=GetItemPossessedBy(oMech,"NW_IT_MSMLMISC07"); //Ettercap Gland
 object oRgntD=GetItemPossessedBy(oMech,"nw_it_msmlmisc25"); //Ichor
 object oRgntE=GetItemPossessedBy(oMech,"NW_IT_MSMLMISC12"); //Fenberry
 object oRgntF=GetItemPossessedBy(oMech,"basiliskeye001"); //Basilisk Eye
 object oRgntG=GetItemPossessedBy(oMech,"NW_IT_MSMLMISC14"); //Gargoyle Skull
 object oRgntH=GetItemPossessedBy(oMech,"quartzblue001"); //Blue Quartz Crystal
 effect eVisA=EffectVisualEffect(VFX_FNF_SOUND_BURST);
 effect eVisB=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
 effect eVisC=EffectVisualEffect(VFX_FNF_SMOKE_PUFF);
 effect eVisD=EffectVisualEffect(VFX_FNF_ELECTRIC_EXPLOSION);
 effect eVisE=EffectVisualEffect(VFX_IMP_LIGHTNING_S);
 effect eHitA=EffectDamage(d6(3)+9,DAMAGE_TYPE_ELECTRICAL);
 effect eHitB=EffectDamage(d6()+3);
 float fSize=3.5;
 object oTarget=GetFirstObjectInShape(SHAPE_SPHERE,fSize,lMech);
 int nFailCount=GetLocalInt(OBJECT_SELF,"FAILCOUNT");
 int nXPA=100+d10();
 int nXPB=100-(25*nFailCount);
 int nElix=GetLocalInt(OBJECT_SELF,"ELIXIRCOUNT");
 //effect eFlame=EffectAreaOfEffect(AOE_PER_FOGFIRE,"ss_firefog001","ss_firefog002","****");
 effect eVisF=EffectVisualEffect(VFX_IMP_FLAME_M);
 effect eHitC=EffectDamage(d6(2)+8,DAMAGE_TYPE_FIRE);

 if (nGold < nPrice)
  {
   ActionPauseConversation();
   SpeakString("You do not have enought gold.");
  }

 else
  {
   TakeGoldFromCreature(nPrice,oPC,TRUE);
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisA,lMech);

   if (nRgntA==0 && nRgntB==0 && nRgntC==0 && nRgntD==0 && nRgntE==0 && nRgntF==0 && nRgntG==0 && nRgntH==0)
    {
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisD,lMech);
     SpeakString("Operating the lever does nothing useful, as you have not deposited any reagents the machine can work with.");

     if (nFailCount < 3)
      {
       GiveXPToCreature(oPC,nXPB);
       SetLocalInt(OBJECT_SELF,"FAILCOUNT",nFailCount+1);
      }
    }

   else if (nElix > 15+d3())
    {
     SpeakString("The gnomish machinery malfunctions somehow and explodes in flame!");
     CreateObject(OBJECT_TYPE_PLACEABLE,"pl_flame001",lMech);
     SetLocalInt(OBJECT_SELF,"PCTALK",1);
     SetLocalInt(GetObjectByTag("merchant008"),"PCTALK",2);

     while(GetIsObjectValid(oTarget))
      {
        if (GetObjectType(oTarget)==OBJECT_TYPE_CREATURE && GetIsEnemy(oTarget))
         {
          ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisF,oTarget);
          ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitC,oTarget);
          ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oTarget);
         }

       oTarget=GetNextObjectInShape(SHAPE_SPHERE,fSize,lMech);
      }
    }

   else if (nRgntA > 1 || nRgntB > 1 || nRgntC > 1 || nRgntD > 1 || nRgntE > 1 || nRgntF > 1 || nRgntG > 1 || nRgntH > 1)
    {
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisD,lMech);
     SpeakString("The machine cannot properly process multiple reagents of the same type. Attempting to make it do so causes a dangerous discharge of energy.");

     while(GetIsObjectValid(oTarget))
      {
        if (GetObjectType(oTarget)==OBJECT_TYPE_CREATURE && GetIsEnemy(oTarget))
         {
          ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisE,oTarget);
          ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oTarget);
          ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oTarget);
         }

       oTarget=GetNextObjectInShape(SHAPE_SPHERE,fSize,lMech);
      }

     if (nFailCount < 3)
      {
       GiveXPToCreature(oPC,nXPB+d10(2));
       SetLocalInt(OBJECT_SELF,"FAILCOUNT",nFailCount+1);
      }
    }

   else if (nRgntA==1 && nRgntB==0 && nRgntC==0 && nRgntD==1 && nRgntE==0 && nRgntF==0 && nRgntG==0 && nRgntH==1)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oMech);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisC,lMech);
     SpeakString("The reagents placed in the machine have been combined into a useful elixir.");
     GiveXPToCreature(oPC,nXPA);
     CreateItemOnObject("elementelx001",oMech);
     SetLocalInt(OBJECT_SELF,"ELIXIRCOUNT",nElix+1);
    }

   else if (nRgntA==0 && nRgntB==1 && nRgntC==0 && nRgntD==0 && nRgntE==1 && nRgntF==1 && nRgntG==0 && nRgntH==0)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oMech);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisC,lMech);
     SpeakString("The reagents placed in the machine have been combined into a useful elixir.");
     GiveXPToCreature(oPC,nXPA);
     CreateItemOnObject("magprotelx001",oMech);
     SetLocalInt(OBJECT_SELF,"ELIXIRCOUNT",nElix+1);
    }

   else if (nRgntA==0 && nRgntB==0 && nRgntC==1 && nRgntD==0 && nRgntE==0 && nRgntF==1 && nRgntG==1 && nRgntH==0)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oMech);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisC,lMech);
     SpeakString("The reagents placed in the machine have been combined into a useful elixir.");
     GiveXPToCreature(oPC,nXPA);
     CreateItemOnObject("negprotelx001",oMech);
     SetLocalInt(OBJECT_SELF,"ELIXIRCOUNT",nElix+1);
    }

   else if (nRgntA==1 && nRgntB==0 && nRgntC==0 && nRgntD==1 && nRgntE==0 && nRgntF==0 && nRgntG==1 && nRgntH==0)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oMech);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisC,lMech);
     SpeakString("The reagents placed in the machine have been combined into a useful elixir.");
     GiveXPToCreature(oPC,nXPA);
     CreateItemOnObject("damageelx001",oMech);
     SetLocalInt(OBJECT_SELF,"ELIXIRCOUNT",nElix+1);
    }

   else if (nRgntA==0 && nRgntB==1 && nRgntC==0 && nRgntD==0 && nRgntE==1 && nRgntF==0 && nRgntG==0 && nRgntH==1)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oMech);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisC,lMech);
     SpeakString("The reagents placed in the machine have been combined into a useful elixir.");
     GiveXPToCreature(oPC,nXPA);
     CreateItemOnObject("etherelx001",oMech);
     SetLocalInt(OBJECT_SELF,"ELIXIRCOUNT",nElix+1);
    }

   else if (nRgntA==0 && nRgntB==1 && nRgntC==1 && nRgntD==1 && nRgntE==0 && nRgntF==0 && nRgntG==0 && nRgntH==0)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oMech);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisC,lMech);
     SpeakString("The reagents placed in the machine have been combined into a useful elixir.");
     GiveXPToCreature(oPC,nXPA);
     CreateItemOnObject("physelx001",oMech);
     SetLocalInt(OBJECT_SELF,"ELIXIRCOUNT",nElix+1);
    }

   else
    {
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisD,lMech);
     SpeakString("The particular combination of reagents placed in the machine apparently produces nothing useful.");

     if (nFailCount < 3)
      {
       GiveXPToCreature(oPC,nXPB);
       SetLocalInt(OBJECT_SELF,"FAILCOUNT",nFailCount+1);
      }
    }

   if (GetIsObjectValid(oRgntA))
     {
      DestroyObject(oRgntA);
      SetLocalInt(oMech,"REAGENTA",nRgntA-1);
     }

   if (GetIsObjectValid(oRgntB))
     {
      DestroyObject(oRgntB);
      SetLocalInt(oMech,"REAGENTB",nRgntB-1);
     }

   if (GetIsObjectValid(oRgntC))
     {
      DestroyObject(oRgntC);
      SetLocalInt(oMech,"REAGENTC",nRgntC-1);
     }

   if (GetIsObjectValid(oRgntD))
     {
      DestroyObject(oRgntD);
      SetLocalInt(oMech,"REAGENTD",nRgntD-1);
     }

   if (GetIsObjectValid(oRgntE))
     {
      DestroyObject(oRgntE);
      SetLocalInt(oMech,"REAGENTE",nRgntE-1);
     }

   if (GetIsObjectValid(oRgntF))
     {
      DestroyObject(oRgntF);
      SetLocalInt(oMech,"REAGENTF",nRgntF-1);
     }

   if (GetIsObjectValid(oRgntG))
     {
      DestroyObject(oRgntG);
      SetLocalInt(oMech,"REAGENTG",nRgntG-1);
     }

   if (GetIsObjectValid(oRgntH))
     {
      DestroyObject(oRgntH);
      SetLocalInt(oMech,"REAGENTH",nRgntH-1);
     }

   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
  }
}
