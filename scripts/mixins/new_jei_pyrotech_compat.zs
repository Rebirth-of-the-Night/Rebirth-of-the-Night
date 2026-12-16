#loader mixin
#modloaded pyrotech
#modloaded jei

import native.mezz.jei.plugins.vanilla.crafting.CraftingRecipeChecker;
import native.mezz.jei.api.IJeiHelpers;
import native.net.minecraft.item.crafting.IRecipe;

#mixin {targets: "com.codetaylor.mc.pyrotech.modules.tech.basic.plugin.jei.PluginJEI"}
zenClass PyrotechJeiPluginFix {
    #mixin Redirect
    #{
    #   method: "register",
    #   at: {value: "INVOKE", target: "Lmezz/jei/plugins/vanilla/crafting/CraftingRecipeChecker;getValidRecipes(Lmezz/jei/api/IJeiHelpers;)Ljava/util/List;"}
    #}
    function fixNewerJeiCompat(original as IJeiHelpers) as [IRecipe] {
        // HEI and JEI before 1004 return List<IRecipe>, newer JEI returns Pair<List,Whatev> so we just return Pair.getLeft() to fix
        return CraftingRecipeChecker.getValidRecipes(original).getLeft() as [IRecipe];
    }
}