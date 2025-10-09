void main()
{
 object oMove=GetObjectByTag("wp_zarala003");
 float fDist=GetDistanceBetween(OBJECT_SELF,oMove);

 if (fDist > 1.0)
  ActionMoveToObject(oMove);
}
