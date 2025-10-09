void main()
{
 int nActive=GetLocalInt(OBJECT_SELF,"X2_L_PLC_ACTIVATED_STATE");

 if (nActive==TRUE)
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SetLocalInt(OBJECT_SELF,"X2_L_PLC_ACTIVATED_STATE",FALSE);

  }

 else
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SetLocalInt(OBJECT_SELF,"X2_L_PLC_ACTIVATED_STATE",TRUE);
  }
}
