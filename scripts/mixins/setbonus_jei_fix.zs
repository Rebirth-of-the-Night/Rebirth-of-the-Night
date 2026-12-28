#loader mixin

import mixin.CallbackInfoReturnable;

#mixin {targets: "mezz.jei.ingredients.ThreadedJEITooltipReloader"}
zenClass MixinThreadedJEITooltipReloader {
    #mixin Static
    #mixin Inject {method: "needsReload", at: {value: "HEAD"}, cancellable: true}
    function fixNeedsReload(cir as CallbackInfoReturnable) as void {
        cir.setReturnValue(true);
    }
}