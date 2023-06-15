
#include <libdragon.h>
#include <stdio.h>
#include "menu.h"
#include "main.h"

void menu_controls(display_context_t disp)
{
    printText("          - Controls -", 4, 4, disp);
    printText(" ", 4, -1, disp);
    printText("      (L): Show CPak menu", 4, -1, disp);
    printText(" ", 4, -1, disp);
    printText("      (Z): Show menu info", 4, -1, disp);
    printText(" ", 4, -1, disp);
    printText("      (A): Enter ROM/directory", 4, -1, disp);
    printText("           / CPak", 4, -1, disp);
    printText(" ", 4, -1, disp);
    printText("      (B): Back/Cancel", 4, -1, disp);
    printText(" ", 4, -1, disp);
    printText("  (START): Start last ROM", 4, -1, disp);
    printText(" ", 4, -1, disp);
    printText("   [C](<): Show ROM info/CPak", 4, -1, disp);
    printText("           content view", 4, -1, disp);
    printText(" ", 4, -1, disp);
    printText("   [C](>): Edit ROM config", 4, -1, disp);
    printText(" ", 4, -1, disp);
    printText("   [C](^): View full filename", 4, -1, disp);
    printText(" ", 4, -1, disp);
    printText("   [C](v): Show Top 15 ROMs", 4, -1, disp);
    printText(" ", 4, -1, disp);
    printText("(R) + (L): Delete a file", 4, -1, disp);
}
