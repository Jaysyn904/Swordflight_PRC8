//Debugging Script, prevents NPCs from going through door transitions in certain situations.
void main()
{
 object oPC=GetClickingObject();

 if (!GetIsPC(oPC))
  return;

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
