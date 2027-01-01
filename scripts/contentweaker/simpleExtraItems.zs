#loader contenttweaker

import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.ItemFood;
import mods.contenttweaker.Item;
import mods.contenttweaker.Color;
import mods.contenttweaker.Commands;
import mods.contenttweaker.IItemRightClick;
import crafttweaker.world.IWorld;
import crafttweaker.util.IRandom;

static dirtPileNames as string[] = [
    "silty_dirt_pile",
    "loamy_dirt_pile",
    "sandy_dirt_pile",
    "defiled_dirt_pile",
    "aether_dirt_pile"
];

for name in dirtPileNames {
    var pile as Item = VanillaFactory.createItem(name);
    pile.maxStackSize = 256;
    pile.register();
}

var bandage = VanillaFactory.createItemFood("bandage", 0);
bandage.saturation = 0.0;
bandage.itemUseAction = "BOW";
bandage.alwaysEdible = true;
bandage.onItemFoodEaten = function(stack, world, player) {if (!world.isRemote()) {
    player.heal(6);
    var x as int = player.x as int;
    var y as int = player.y as int;
    var z as int = player.z as int;
    var playername = player.name as string;
    player.executeCommand("playsound minecraft:entity.llama.swag master @a ~ ~ ~");
    server.commandManager.executeCommand(server, "execute "~playername~" "~x~" "~y~" "~z~" title @p actionbar \"+3 Hearts\" ");
    server.commandManager.executeCommand(server, "particle heart ~ ~2.25 ~ 0 0 0 0 0 force @a");
    server.commandManager.executeCommand(server, "effect @p potioncore:vulnerable 10 1");
	server.commandManager.executeCommand(server, "effect @p prey:prey 20 0 true");
	player.setCooldown(stack, 180);
}}; 
bandage.register();

var bandage_salve = VanillaFactory.createItemFood("bandage_salve", 0);
bandage_salve.saturation = 0.0;
bandage_salve.itemUseAction = "BOW";
bandage_salve.alwaysEdible = true;
bandage_salve.onItemFoodEaten = function(stack, world, player) {if (!world.isRemote()) {
    player.heal(7);
    var x as int = player.x as int;
    var y as int = player.y as int;
    var z as int = player.z as int;
    var playername = player.name as string;
    player.executeCommand("playsound minecraft:entity.llama.swag master @a ~ ~ ~");
    server.commandManager.executeCommand(server, "execute "~playername~" "~x~" "~y~" "~z~" title @p actionbar \"+3.5 Hearts\" ");
    server.commandManager.executeCommand(server, "particle heart ~ ~2.25 ~ 0 0 0 0 0 force @a");
	server.commandManager.executeCommand(server, "effect @p minecraft:regeneration 8");
    server.commandManager.executeCommand(server, "effect @p potioncore:vulnerable 10 1");
	server.commandManager.executeCommand(server, "effect @p prey:prey 30 0 true");
	player.setCooldown(stack, 180);
}}; 
bandage_salve.register();

var suturing_kit = VanillaFactory.createItemFood("suturing_kit", 0);
suturing_kit.saturation = 0.0;
suturing_kit.itemUseAction = "BOW";
suturing_kit.alwaysEdible = true;
suturing_kit.onItemFoodEaten = function(stack, world, player) {if (!world.isRemote()) {
    player.heal(30);
    var x as int = player.x as int;
    var y as int = player.y as int;
    var z as int = player.z as int;
    var playername = player.name as string;
    player.executeCommand("playsound minecraft:entity.llama.swag master @a ~ ~ ~");
    server.commandManager.executeCommand(server, "execute "~playername~" "~x~" "~y~" "~z~" title @p actionbar \"+6 Hearts\" ");
    server.commandManager.executeCommand(server, "particle heart ~ ~2.25 ~ 0 0 0 0 0 force @a");
	server.commandManager.executeCommand(server, "effect @p minecraft:regeneration 21");
    server.commandManager.executeCommand(server, "effect @p potioncore:vulnerable 30 2");
	player.setCooldown(stack, 450);
}}; 
suturing_kit.register();

// animated brain
val animated_brain = VanillaFactory.createItem("animated_brain");
animated_brain.register();

// valkyrie rework
val valkyrien_plate = VanillaFactory.createItem("valkyrien_plate");
valkyrien_plate.register();

val electrum_core = VanillaFactory.createItem("electrum_core");
electrum_core.register();

// blowpipe
var blowpipe = VanillaFactory.createItem("blowpipe");
blowpipe.maxStackSize = 1;
blowpipe.maxDamage = 2048;
blowpipe.register();
var glass_bead = VanillaFactory.createItem("glass_bead");
glass_bead.maxStackSize = 256;
glass_bead.register();
var vis_bead = VanillaFactory.createItem("vis_bead");
vis_bead.maxStackSize = 256;
vis_bead.register();

// bags of...
// nails
var bag_nails = VanillaFactory.createItem("bag_nails");
bag_nails.maxStackSize = 1;
bag_nails.maxDamage = 2048;
bag_nails.register();

// coins
var bag_coins = VanillaFactory.createItem("bag_coins");
bag_coins.maxStackSize = 1;
bag_coins.maxDamage = 9999;
bag_coins.register();

var seed_oil = VanillaFactory.createItem("seed_oil");
seed_oil.maxStackSize = 1;
seed_oil.maxDamage = 25;
seed_oil.register();

var wood_stain = VanillaFactory.createItem("wood_stain");
wood_stain.maxStackSize = 1;
wood_stain.maxDamage = 25;
wood_stain.register();

var wood_bleach = VanillaFactory.createItem("wood_bleach");
wood_bleach.maxStackSize = 1;
wood_bleach.maxDamage = 25;
wood_bleach.register();

// tools
var mythril_mattock = VanillaFactory.createItem("mythril_mattock");
mythril_mattock.maxStackSize = 1;
mythril_mattock.maxDamage = 6969;
mythril_mattock.rarity = "rare";
mythril_mattock.toolClass = "pickaxe";
mythril_mattock.toolLevel = 4;
mythril_mattock.register();

var steel_crowbar = VanillaFactory.createItem("steel_crowbar");
steel_crowbar.maxStackSize = 1;
steel_crowbar.maxDamage = 1795;
steel_crowbar.toolClass = "pickaxe";
steel_crowbar.toolLevel = 2;
//steel_crowbar.itemDestroySpeed = 12;
steel_crowbar.register();

var mythril_masonpick = VanillaFactory.createItem("mythril_masonpick");
mythril_masonpick.maxStackSize = 1;
mythril_masonpick.maxDamage = 2633;
mythril_masonpick.rarity = "rare";
mythril_masonpick.toolClass = "pickaxe";
mythril_masonpick.toolLevel = 4;
//mythril_masonpick.itemDestroySpeed = 12;
mythril_masonpick.register();

var sfs_masonpick = VanillaFactory.createItem("sfs_masonpick");
sfs_masonpick.maxStackSize = 1;
sfs_masonpick.maxDamage = 8988;
sfs_masonpick.rarity = "rare";
sfs_masonpick.toolClass = "pickaxe";
sfs_masonpick.toolLevel = 4;
//sfs_masonpick.itemDestroySpeed = 18;
sfs_masonpick.register();

var harmony_staff = VanillaFactory.createItem("harmony_staff");
harmony_staff.maxStackSize = 1;
harmony_staff.maxDamage = 1024;
harmony_staff.register();

var sowing_scepter = VanillaFactory.createItem("sowing_scepter");
sowing_scepter.maxStackSize = 1;
sowing_scepter.maxDamage = 1024;
sowing_scepter.register();

// misc
static generalItemNames as string[] = [
    "coint1",
    "coint2",
    "coint3",
    "coint4",
    "nethercoin",
    "four_gems",
    "four_gem_ingots",
    "phosphophyllite",
    "4leaf_clover",
    "5leaf_clover",
    "spider_silk",
    "greasy_stem",
	"coke_pieces",
	"halolite_shard",
	"sunstone_shard",
	"sunstone_shard_ga",
	"sunstone_shard_ag",
	"still_gale",
	"solid_ember",
	"unspoken_ripple",
	"withering_bone",
	"scapula",
    "crafting_tools",
    "info",
    "rice_paddy_dummy"
];

for name in generalItemNames {
    VanillaFactory.createItem(name).register();
}

// sfs
static sfsArtifactNames as string[] = [
    "sfs_artifact",
    "sfs_artifact1",
    "sfs_artifact2",
    "sfs_artifact3",
    "sfs_artifact4",
    "sfs_artifact5",
    "sfs_artifact6",
    "sfs_artifact7",
    "sfs_artifact8"
];

for name in sfsArtifactNames {
    VanillaFactory.createItem(name).register();
}

// Steel artifacts
val sa1 = VanillaFactory.createItem("steel_artifact");
sa1.register();

val ferrought_jewelbox = VanillaFactory.createItem("ferrought_jewelbox");
ferrought_jewelbox.register();

// non-ingot ingots
val sapphire = VanillaFactory.createItem("sapphire_ingot");
sapphire.register();
val ruby = VanillaFactory.createItem("ruby_ingot");
ruby.register();
val peridot = VanillaFactory.createItem("peridot_ingot");
peridot.register();
val zanite = VanillaFactory.createItem("zanite_ingot");
zanite.register();
val exorite = VanillaFactory.createItem("exorite_ingot");
exorite.register();

// Balancing ingredients
static miscItemBalancing as string[] = [
    "tattered_hide",
    "monster_hide",
    "unfired_totem_base",
    "redstuff",
    "draff",
    "fiery_sludge",
    "ground_fiery_netherrack",
	"hide_tiny_scraped",
	"hide_tiny_tanned",
	"leather_tiny"
];

for name in miscItemBalancing {
    VanillaFactory.createItem(name).register();
}

val cooking_kit = VanillaFactory.createItem("cooking_kit");
cooking_kit.maxDamage = 420;
cooking_kit.maxStackSize = 1;
cooking_kit.register();
val cooking_kit_quality = VanillaFactory.createItem("cooking_kit_quality");
cooking_kit_quality.maxDamage = 840;
cooking_kit_quality.maxStackSize = 1;
cooking_kit_quality.register();
val cooking_kit_elite = VanillaFactory.createItem("cooking_kit_elite");
cooking_kit_elite.maxDamage = 1260;
cooking_kit_elite.maxStackSize = 1;
cooking_kit_elite.register();
val cooking_kit_premium = VanillaFactory.createItem("cooking_kit_premium");
cooking_kit_premium.maxDamage = 2100;
cooking_kit_premium.maxStackSize = 1;
cooking_kit_premium.register();
val cooking_kit_master = VanillaFactory.createItem("cooking_kit_master");
cooking_kit_master.maxDamage = 4200;
cooking_kit_master.maxStackSize = 1;
cooking_kit_master.register();

static rawOreNames as string[] = [
    "raw_tin",
    "raw_copper",
    "raw_iron",
    "raw_silver",
    "raw_gold",
    "raw_gravitite",
    "raw_viridium",
    "raw_mythril",
	"pyrite"
];

for name in rawOreNames {
    VanillaFactory.createItem(name).register();
}

// Cut Gems
static gemNames as string[] = [
    "pristine_diamond",
    "suntouched_diamond",
    "poisonetched_emerald",
    "overgrown_emerald",
    "fortified_ruby",
    "earthen_ruby",
    "waterlogged_sapphire",
    "abyssal_sapphire",
    "lucky_peridot",
    "parity_peridot",
    "flashfired_cincinnasite",
    "corrupted_cincinnasite",
    "fireetched_onyx",
    "soulinfused_onyx",
    "holy_zanite",
    "electrified_zanite",
    "voidseen_exorite",
    "animated_exorite",
    "draconium",
    "faerite",
	"pit_eye"
];

for name in gemNames {
    VanillaFactory.createItem(name).register();
}

// Bricks
static brickNames as string[] = [
    "brick_end",
    "brick_white",
    "brick_red_granite",
    "brick_black_granite",
    "brick_rhyolite",
    "brick_andesite",
    "brick_gabbro",
    "brick_basalt",
    "brick_komatiite",
    "brick_dacite",
    "brick_gneiss",
    "brick_eclogite",
    "brick_marble",
    "brick_quartzite",
    "brick_blue_schist",
    "brick_green_schist",
    "brick_soapstone",
    "brick_migmatite",
    "brick_blue_slate",
    "brick_green_slate",
    "brick_purple_slate",
    "brick_magicked",
    "brick_serpentinite",
    "brick_limestone",
    "brick_chalk",
    "brick_shale",
    "brick_siltstone",
    "brick_lignite",
    "brick_dolomite",
    "brick_greywacke",
    "brick_chert",
    "brick_brimstone",
    "brick_permafrost",
    "brick_dreadstone",
    "brick_holystone",
    "brick_sandstone",
    "brick_red_sandstone",
    "brick_soul_sandstone",
    "brick_black_basalt"
];

for name in brickNames {
    VanillaFactory.createItem(name).register();
}

// Ludom Cards
static cardNames as string[] = [
    "01_lower_pillar",
    "02_lower_chain",
    "03_lower_crown",
    "04_lower_sun",
    "05_lower_great_moon",
    "06_lower_evenstar",
    "07_lower_crescent_moon",
    "08_lower_fallen_droplet",
    "09_upper_blind_monarch",
    "10_upper_shapeshifter",
    "11_upper_winged_flower",
    "12_upper_headed_urn",
    "13_upper_veiled_shadow",
    "14_upper_imprisoned",
    "15_upper_beheaded",
    "16_upper_wandering_mind",
    "17_upper_throne",
    "18_upper_duel",
    "19_upper_maw",
    "20_upper_clover",
    "21_upper_velunith",
    "22_upper_clouded_wheel",
    "23_upper_inverted_knife",
    "24_upper_framed_hand"
];

for name in cardNames {
    var card as Item = VanillaFactory.createItem(name);
    card.maxStackSize = 1;
    card.register();
}

// Peculiar items
val heartofthefallen = VanillaFactory.createItem("heartofthefallen");
heartofthefallen.register();

val heavensheart = VanillaFactory.createItem("heavensheart");
heavensheart.register();

val heart_of_fire = VanillaFactory.createItem("heart_of_fire");
heart_of_fire.register();

val adhesive_shadow = VanillaFactory.createItem("adhesive_shadow");
adhesive_shadow.register();

val shard_of_night = VanillaFactory.createItem("shard_of_night");
shard_of_night.register();

val brain = VanillaFactory.createItem("brain");
brain.register();

val slayers_tattered_journal = VanillaFactory.createItem("slayers_tattered_journal");
slayers_tattered_journal.register();

val grove_tear = VanillaFactory.createItem("grove_tear");
grove_tear.register();

val purifying_signet = VanillaFactory.createItem("purifying_signet");
purifying_signet.register();

val stormcloud = VanillaFactory.createItem("stormcloud");
stormcloud.register();

val mercurial_ooze = VanillaFactory.createItem("mercurial_ooze");
mercurial_ooze.register();

val broken_stick = VanillaFactory.createItem("broken_stick");
broken_stick.register();

val necrobrain = VanillaFactory.createItem("necromantic_brain");
necrobrain.register();

val wroughtcore = VanillaFactory.createItem("wrought_animation_core");
wroughtcore.register();

val voidscall = VanillaFactory.createItem("voids_call");
voidscall.register();

val giant_red_flower_petal = VanillaFactory.createItem("giant_red_flower_petal");
giant_red_flower_petal.register();

val giant_yellow_flower_petal = VanillaFactory.createItem("giant_yellow_flower_petal");
giant_yellow_flower_petal.register();

val giant_blue_flower_petal = VanillaFactory.createItem("giant_blue_flower_petal");
giant_blue_flower_petal.register();

val xp_tome_mundane = VanillaFactory.createItem("xp_tome_mundane");
xp_tome_mundane.register();

val xp_tome_arcane = VanillaFactory.createItem("xp_tome_arcane");
xp_tome_arcane.register();

// ancient cache
var ancientcache = VanillaFactory.createItem("ancient_cache");

static ancientCacheWeapons as string[] = [
	"saber_electrum 1 0 {display:{Name:\"§cAnhelare's Tongue\"}}",
	"throwing_knife_electrum 1 0 {display:{Name:\"§cForeck\"}}",
	"halberd_electrum 1 0 {display:{Name:\"§cWingcutter\"}}",
	"warhammer_electrum 1 0 {display:{Name:\"§cThe Handle\"}}",
	"hammer_electrum 1 0 {display:{Name:\"§cThe Tenderizer\"}}",
	"lance_electrum 1 0 {display:{Name:\"§cBarako War Lance\"}}",
	"rapier_electrum 1 0 {display:{Name:\"§cThe Needle\"}}",
	"greatsword_electrum 1 0 {display:{Name:\"§cOnyx Slayer Greatsword\"}}",
	"longsword_electrum 1 0 {display:{Name:\"§cVoid's Howl\"}}",
	"staff_electrum 1 0 {display:{Name:\"§cRu Yi Jin Gu Bang\"}}",
    "boomerang_electrum 1 0 {display:{Name:\"§cThe 4th Whisper\"}}",
    "dagger_electrum 1 0 {display:{Name:\"§cForbidden Dagger\"}}",
    "spear_electrum 1 0 {display:{Name:\"§cForbidden Spear\"}}",
    "pike_electrum 1 0 {display:{Name:\"§cForbidden Pike\"}}",
    "throwing_axe_electrum 1 0 {display:{Name:\"§cForbidden Throwing Axe\"}}",
    "battleaxe_electrum 1 0 {display:{Name:\"§cForbidden Battleaxe\"}}",
    "glaive_electrum 1 0 {display:{Name:\"§cForbidden Glaive\"}}",
    "longbow_electrum 1 0 {display:{Name:\"§cForbidden Longbow\"}}",
    "mace_electrum 1 0 {display:{Name:\"§cForbidden Flanged Mace\"}}",
    "javelin_electrum 1 0 {display:{Name:\"§cForbidden Javelin\"}}",
    "katana_electrum 1 0 {display:{Name:\"§cForbidden Katana\"}}"
];

ancientcache.maxStackSize = 1;
ancientcache.itemRightClick = function(stack, world, player, hand) {
    if (world.isRemote()) { return "PASS"; }
    var randomfac = world.random.nextInt(ancientCacheWeapons.length+1) as int;
    if (randomfac < ancientCacheWeapons.length) {
    	Commands.call("give @p spartanweaponry:"~ancientCacheWeapons[randomfac], player, world, false, true);
    }
    stack.shrink(1);
    return "SUCCESS";
};
ancientcache.register();