void RemoveBeamEffect(object oStatue)
 {
  effect eRemove=GetFirstEffect(oStatue);

  while (GetIsEffectValid(eRemove))
   {
    if (GetEffectType(eRemove)==EFFECT_TYPE_BEAM)
          RemoveEffect(oStatue,eRemove);

    eRemove=GetNextEffect(oStatue);
   }
 }


void main()
{
 object oPC=GetPCSpeaker();
 object oEye=GetItemPossessedBy(oPC,"eyeblue001");
 object oStatueA=GetObjectByTag("pl_puzzbehold001");
 object oStatueB=GetObjectByTag("pl_puzzbehold002");
 object oStatueC=GetObjectByTag("pl_puzzbehold003");
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),1));
 effect eBeamA=SupernaturalEffect(EffectBeam(VFX_BEAM_ODD,oStatueA,BODY_NODE_CHEST));
 effect eBeamB=SupernaturalEffect(EffectBeam(VFX_BEAM_FIRE_W,oStatueA,BODY_NODE_CHEST));
 effect eBeamC=SupernaturalEffect(EffectBeam(VFX_BEAM_LIGHTNING,oStatueA,BODY_NODE_CHEST));
 effect eBeamD=SupernaturalEffect(EffectBeam(VFX_BEAM_ODD,oStatueB,BODY_NODE_CHEST));
 effect eBeamE=SupernaturalEffect(EffectBeam(VFX_BEAM_FIRE_W,oStatueB,BODY_NODE_CHEST));
 effect eBeamF=SupernaturalEffect(EffectBeam(VFX_BEAM_LIGHTNING,oStatueB,BODY_NODE_CHEST));
 effect eBeamG=SupernaturalEffect(EffectBeam(VFX_BEAM_ODD,oStatueC,BODY_NODE_CHEST));
 effect eBeamH=SupernaturalEffect(EffectBeam(VFX_BEAM_FIRE_W,oStatueC,BODY_NODE_CHEST));
 effect eBeamI=SupernaturalEffect(EffectBeam(VFX_BEAM_LIGHTNING,oStatueC,BODY_NODE_CHEST));

 SetLocalInt(OBJECT_SELF,"LEFT",1);
 DestroyObject(oEye);

 if (nID==1)
  {
   if (GetLocalInt(oStatueB,"RIGHT")==1)
    {
     RemoveBeamEffect(oStatueA);
     ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBeamF,oStatueA);
    }

   else if (GetLocalInt(oStatueB,"RIGHT")==2)
    {
     RemoveBeamEffect(oStatueA);
     ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBeamD,oStatueA);
    }
  }

 else if (nID==2)
  {
   if (GetLocalInt(oStatueC,"RIGHT")==1)
    {
     RemoveBeamEffect(oStatueB);
     ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBeamI,oStatueB);
    }

   else if (GetLocalInt(oStatueC,"RIGHT")==2)
    {
     RemoveBeamEffect(oStatueB);
     ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBeamG,oStatueB);
    }
  }

  else if (nID==3)
  {
   if (GetLocalInt(oStatueA,"RIGHT")==1)
    {
     RemoveBeamEffect(oStatueC);
     ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBeamC,oStatueC);
    }

   else if (GetLocalInt(oStatueA,"RIGHT")==2)
    {
     RemoveBeamEffect(oStatueC);
     ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBeamA,oStatueC);
    }
  }
}
