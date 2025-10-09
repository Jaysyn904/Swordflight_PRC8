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
 int nRight=GetLocalInt(OBJECT_SELF,"RIGHT");
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),1));
 object oStatueA=GetObjectByTag("pl_puzzbehold001");
 object oStatueB=GetObjectByTag("pl_puzzbehold002");
 object oStatueC=GetObjectByTag("pl_puzzbehold003");

 if (nRight==1)
  CreateItemOnObject("eyeblue001",oPC);

 else if (nRight==2)
  CreateItemOnObject("eyered001",oPC);

 if (nID==1)
  {
   RemoveBeamEffect(oStatueC);
  }

 else if (nID==2)
  {
   RemoveBeamEffect(oStatueA);
  }

 else if (nID==3)
  {
   RemoveBeamEffect(oStatueB);
  }

 SetLocalInt(OBJECT_SELF,"RIGHT",0);
}
