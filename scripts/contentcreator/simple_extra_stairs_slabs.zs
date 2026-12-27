#loader preinit
import contentcreator.block.GenericBlock;
import crafttweaker.block.IMaterial as Mat;
import crafttweaker.block.IBlockState;

/*
File intended to store ContentCreator block registry helper functions and their entries. Currently divided in:
- stairs
- slab
*/

function registerStairs(name as string, modelState as IBlockState, tool as string = "", toolLevel as int = 0, hardness as float = -1.0, resistance as float = -1.0) {

    var stairs = GenericBlock.createStairs(name, modelState);
    if (tool != "") {
        stairs.setHarvestLevel(tool, toolLevel);
    }
    if (hardness >= 0.0 && resistance >= 0.0) {
        stairs.setStrength(hardness, resistance);
    } else if (hardness >= 0.0) {
        stairs.setHardness(hardness);
    }
    stairs.register();
}

function registerSlab(material as Mat, name as string, tool as string = "", toolLevel as int = 0, hardness as float = -1.0, resistance as float = -1.0) {

    var slab = GenericBlock.createSlab(material, name);
    if (tool != "") {
        slab.setHarvestLevel(tool, toolLevel);
    }
    if (hardness >= 0.0 && resistance >= 0.0) {
        slab.setStrength(hardness, resistance);
    } else if (hardness >= 0.0) {
        slab.setHardness(hardness);
    }
    slab.register();
}


///////////////////////////////////////////////

// Function Syntax:
//
// registerStairs(name as string, modelState as IBlockState, [tool as string, toolLevel as int, hardness as float, resistance as float]);
// example: registerStairs("limestone_cobblestone_stairs", <blockstate:minecraft:stone_stairs>, "pickaxe", 0, 6.75f);
//
// registerSlab(material as Mat, name as string, [tool as string, toolLevel as int, hardness as float, resistance as float]);
// example: registerSlab(rock, "limestone_cobblestone_slab", "pickaxe", 0, 4.5f);


val rock = Mat.rock();
val iron = Mat.iron();

val ubStones = ["limestone", "chalk", "shale", "siltstone", "dolomite", "greywacke", "chert"] as string[];


// Stairs
// simple: registerStairs("name", <blockstate:minecraft:stone_stairs>);
// custom: registerStairs("name", <blockstate:minecraft:iron_block>, "toolClass", harvestLevel, hardness, blastResistance);

// Underground Biomes
for stone in ubStones {
    registerStairs(stone + "_cobblestone_stairs", <blockstate:minecraft:stone_stairs>, "pickaxe", 0, 6.75f);
    registerStairs(stone + "_brick_stairs", <blockstate:minecraft:stone_stairs>, "pickaxe", 1, 13.5f);
}

// Content Tweaker
val rockStairs = [
    "blendrein_stairs",
    "coade_stone_polished_stairs",
    "white_sandstone_brick_stairs",
    "red_granite_sandstone_brick_stairs",
    "polished_raktan_stairs",
    "smooth_raktan_stairs",
    "raktan_brick_stairs"
] as string[];

for stair in rockStairs {
    registerStairs(stair, <blockstate:minecraft:stone_stairs>);
}

val ironStairs = [
    "ferrought_corrugated_stairs",
    "electrum_stairs",
    "ferrought_plate_stairs",
    "cincinnasite_stairs",
    "cincinnasite_brick_stairs",
    "small_cincinnasite_tile_stairs"
] as string[];

for stair in ironStairs {
    registerStairs(stair, <blockstate:minecraft:iron_block>);
}

// Worldspine
registerStairs("worldspine_stairs", <blockstate:minecraft:stone_stairs>, "pickaxe", 99, 350.0, 3600000.0);


// Slabs
// simple: registerSlab(rock, "name");
// custom: registerSlab(iron, "name", "toolClass", harvestLevel, hardness, blastResistance);

// Underground Biomes
for stone in ubStones {
    registerSlab(rock, stone + "_cobblestone_slab", "pickaxe", 0, 4.5f);
    registerSlab(rock, stone + "_brick_slab", "pickaxe", 1, 9.0f);
}

// Content Tweaker
val rockSlabs = [
    "blendrein_slab",
    "coade_stone_polished_slab",
    "coade_stone_ornate_slab",
    "white_sandstone_brick_slab",
    "red_granite_sandstone_brick_slab",
    "polished_raktan_slab",
    "smooth_raktan_slab",
    "raktan_brick_slab"
] as string[];

for slab in rockSlabs {
    registerSlab(rock, slab);
}

val ironSlabs = [
    "ferrought_corrugated_slab",
    "electrum_slab",
    "ferrought_plate_slab",
    "cincinnasite_slab",
    "cincinnasite_brick_slab",
    "small_cincinnasite_tile_slab"
] as string[];

for slab in ironSlabs {
    registerSlab(iron, slab);
}

// Worldspine
registerSlab(rock, "worldspine_slab", "pickaxe", 99, 350.0, 3600000.0);