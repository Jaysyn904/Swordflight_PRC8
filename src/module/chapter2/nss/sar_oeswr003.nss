void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 int nSewerA=GetLocalInt(GetModule(),"SEWERAREA3");
 int nKilla;
 int nKillb=1;
 object oReference=GetObjectByTag("wp_sewerexit301");
 object oRat=GetNearestObjectByTag("specwererat003",oReference,1);
 int nTalk=GetLocalInt(oArea,"TYRSWRTALK");
 int nBuff=GetLocalInt(oArea,"BUFFDONE");
 object oTyristA=GetObjectByTag("tyrpaladin101");
 object oTyristB=GetObjectByTag("tyrpaladin102");
 object oTyristC=GetObjectByTag("tyrpaladin103");
 object oTyristD=GetObjectByTag("tyrpaladin104");
 object oTyristE=GetObjectByTag("tyrcleric101");
 object oTyristF=GetObjectByTag("tyrcleric102");
 object oChest=GetObjectByTag("pl_qrztchest001");
 object oQrzt=GetObjectByTag("querzat001");
 effect eMorph=ExtraordinaryEffect(EffectPolymorph(POLYMORPH_TYPE_WERERAT,TRUE));
 effect eBuffA=EffectAttackIncrease(1);
 effect eBuffB=EffectACIncrease(1);
 //object oMoveA=GetObjectByTag("wp_dumpswr301");
 //object oMoveB=GetObjectByTag("wp_dumpswr302");

 if (!GetIsPC(oPC))
  return;

 if (nSewerA==FALSE)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eMorph,oQrzt);

   for (nKilla=1; nKilla <= 5; nKilla++)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oRat);
     nKillb++;
     oRat=GetNearestObjectByTag("specwererat003",oReference,nKillb);
    }

   if (!GetHasSkill(SKILL_ANIMAL_EMPATHY,oPC))
    {
     CreateItemOnObject("sewerkey001",oChest);
     CreateItemOnObject("sewermap001",oChest);
    }

   SetLocalInt(GetModule(),"SEWERAREA3",TRUE);
  }

 if (nTalk==1)
  {
   if (GetIsObjectValid(oTyristA) && !GetIsDead(oTyristA))
    {
     DestroyObject(oTyristA);
     //AssignCommand(oTyristA,JumpToObject(oMoveA));
    }

   if (GetIsObjectValid(oTyristB) && !GetIsDead(oTyristB))
    {
     DestroyObject(oTyristB);
     //AssignCommand(oTyristB,JumpToObject(oMoveB));
    }

   if (GetIsObjectValid(oTyristC) && !GetIsDead(oTyristC))
    {
     DestroyObject(oTyristC);
     //AssignCommand(oTyristC,JumpToObject(oMoveA));
    }

   if (GetIsObjectValid(oTyristD) && !GetIsDead(oTyristD))
    {
     DestroyObject(oTyristD);
     //AssignCommand(oTyristD,JumpToObject(oMoveB));
    }

   if (GetIsObjectValid(oTyristE) && !GetIsDead(oTyristE))
    {
     DestroyObject(oTyristE);
     //AssignCommand(oTyristE,JumpToObject(oMoveA));
    }

   if (GetIsObjectValid(oTyristF) && !GetIsDead(oTyristF))
    {
     DestroyObject(oTyristF);
     //AssignCommand(oTyristE,JumpToObject(oMoveB));
    }

   SetLocalInt(oArea,"TYRSWRTALK",2);
  }

 if (nBuff==FALSE && GetHitDice(oPC) > 8)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBuffA,oTyristA);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBuffB,oTyristA);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBuffA,oTyristB);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBuffB,oTyristB);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBuffA,oTyristC);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBuffB,oTyristC);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBuffA,oTyristD);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBuffB,oTyristD);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBuffA,oTyristE);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBuffB,oTyristE);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBuffA,oTyristF);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBuffB,oTyristF);
   SetLocalInt(oArea,"BUFFDONE",TRUE);
  }
}
