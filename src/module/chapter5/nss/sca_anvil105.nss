void main()
{
 int nAmmo=GetLocalInt(OBJECT_SELF,"AMMOMADE")+1;

 SetLocalInt(OBJECT_SELF,"AMMOMADE",nAmmo);
}
