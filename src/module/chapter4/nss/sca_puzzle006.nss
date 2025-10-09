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
 int nLeft=GetLocalInt(OBJECT_SELF,"LEFT");
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),1));
 object oStatueA=GetObjectByTag("pl_puzzbehold001");
 object oStatueB=GetObjectByTag("pl_puzzbehold002");
 object oStatueC=GetObjectByTag("pl_puzzbehold003");

 if (nLeft==1)
  CreateItemOnObject("eyeblue001",oPC);

 else if (nLeft==2)
  CreateItemOnObject("eyered001",oPC);

 if (nID==1)
  {
   RemoveBeamEffect(oStatueA);
  }

 else if (nID==2)
  {
   RemoveBeamEffect(oStatueB);
  }

 else if (nID==3)
  {
   RemoveBeamEffect(oStatueC);
  }

 SetLocalInt(OBJECT_SELF,"LEFT",0);
}
