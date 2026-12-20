#loader mixin
import native.net.minecraft.block.state.IBlockState;
import native.net.minecraft.init.Blocks;
import native.net.minecraft.util.EnumFacing;
import native.net.minecraft.util.math.BlockPos;
import native.net.minecraft.world.IBlockAccess;
import native.net.minecraftforge.common.IPlantable;

#mixin {targets: "com.unseen.nb.common.blocks.BlockSoulSoil"}
zenClass MixinBlockSoulSoil {

    function canSustainPlant(state as IBlockState, world as IBlockAccess, pos as BlockPos, direction as EnumFacing, plantable as IPlantable) as bool {
        return Blocks.SOUL_SAND.canSustainPlant(Blocks.SOUL_SAND.getDefaultState(), world, pos, direction, plantable);
    }
}
