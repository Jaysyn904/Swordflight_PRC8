void main()
{
 object oPC=GetPCSpeaker();
 object oDeva=GetObjectByTag("deva202");
 effect eVisA=EffectVisualEffect(VFX_IMP_DIVINE_STRIKE_FIRE);
 effect eVisB=EffectVisualEffect(VFX_IMP_FLAME_S);
 object oGund=GetObjectByTag("gund001");
 int nAsc=GetAssociateType(oGund);
 int nCount=GetLocalInt(oDeva,"TORTURE");

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oDeva);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oDeva);
 AssignCommand(oDeva,PlayAnimation(ANIMATION_LOOPING_SPASM,1.0,4.0));
 AssignCommand(oDeva,SpeakString("Arrgh!"));

 if (nCount < 1)
  SetLocalInt(oDeva,"TORTURE",1);


 if (nAsc==ASSOCIATE_TYPE_HENCHMAN)
  {
   if (d2()==2)
    AssignCommand(oGund,SpeakString("Is this really necessary? It's like somethig goblins would do."));

   else
    AssignCommand(oGund,SpeakString("Can't say I approve of this sort of behavior. You're lucky I really need some help."));
   }
}
