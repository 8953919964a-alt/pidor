package eiv2.spawn;

import com.mojang.brigadier.CommandDispatcher;
import com.mojang.brigadier.arguments.IntegerArgumentType;
import com.mojang.brigadier.arguments.StringArgumentType;
import com.mojang.brigadier.suggestion.SuggestionProvider;
import net.minecraft.server.command.CommandManager;
import net.minecraft.server.command.ServerCommandSource;
import net.minecraft.text.Text;
import net.minecraft.entity.passive.VillagerEntity;

/** Команды мода: /eiv2spawn reload | list | spawnnow <точка> | tp <точка> (права 2+), /eiv2dash (все игроки, клавиша F). */
public class Eiv2SpawnCommands {

    public static void register(CommandDispatcher<ServerCommandSource> dispatcher) {
        dispatcher.register(CommandManager.literal("eiv2spawn")
                .requires(s -> s.hasPermissionLevel(2))
                .then(CommandManager.literal("reload").executes(ctx -> {
                    SpawnConfig.load(ctx.getSource().getServer());
                    ctx.getSource().sendFeedback(() -> Text.literal(
                            "EIV2Spawn: config reloaded, " + SpawnConfig.config.points.size() + " points"), true);
                    return 1;
                }))
                .then(CommandManager.literal("list").executes(ctx -> {
                    int npcCount = 0;
                    var w = ctx.getSource().getServer().getOverworld();
                    if (w != null) {
                        for (var e : w.iterateEntities()) if (e instanceof VillagerEntity && e.getCommandTags().contains("e2_npc")) npcCount++;
                    }
                    final int npc = npcCount;
                    ctx.getSource().sendFeedback(() -> Text.literal(
                            "EIV2Spawn: " + SpawnConfig.config.points.size() + " points, "
                                    + SpawnTicker.lastAliveCount + " point mobs alive (last scan), NPC alive: " + npc + ", lastNpcError: " + NpcManager.lastSpawnError + ", bosses: " + BossManager.statusLine()), false);
                    return 1;
                }))
                .then(CommandManager.literal("spawnnow")
                        .then(CommandManager.argument("point", StringArgumentType.word()).executes(ctx -> {
                            String key = StringArgumentType.getString(ctx, "point");
                            SpawnConfig.Point p = SpawnConfig.byKey(key);
                            var src = ctx.getSource();
                            if (p == null) {
                                src.sendFeedback(() -> Text.literal("EIV2Spawn: no point " + key), false);
                                return 0;
                            }
                            var server = src.getServer();
                            boolean ok = SpawnTicker.spawn(server, server.getOverworld(), p);
                            src.sendFeedback(() -> Text.literal("EIV2Spawn: spawn " + key + " -> " + ok), true);
                            return ok ? 1 : 0;
                        })))
                .then(CommandManager.literal("tp")
                        .then(CommandManager.argument("point", StringArgumentType.word()).executes(ctx -> {
                            String key = StringArgumentType.getString(ctx, "point");
                            SpawnConfig.Point p = SpawnConfig.byKey(key);
                            var src = ctx.getSource();
                            if (p == null) {
                                src.sendFeedback(() -> Text.literal("EIV2Spawn: no point " + key), false);
                                return 0;
                            }
                            try {
                                var player = src.getPlayer();
                                player.requestTeleport(p.x + 0.5, p.y + 2, p.z + 0.5);
                                src.sendFeedback(() -> Text.literal("EIV2Spawn: tp to " + key), false);
                                return 1;
                            } catch (Exception ex) {
                                src.sendFeedback(() -> Text.literal("EIV2Spawn: tp needs a player"), false);
                                return 0;
                            }
                        })))
                .then(CommandManager.literal("npcspawn").executes(ctx -> {
                    var src = ctx.getSource();
                    try {
                        var player = src.getPlayer();
                        var world = src.getServer().getOverworld();
                        String res = NpcManager.debugSpawn(world, player);
                        int cnt = 0;
                        for (var e : world.iterateEntities()) if (e instanceof VillagerEntity && e.getCommandTags().contains("e2_npc")) cnt++;
                        final String r = res;
                        final int c = cnt;
                        src.sendFeedback(() -> Text.literal("EIV2Spawn npcspawn: " + r + " | NPC alive now: " + c), false);
                    } catch (Exception ex) {
                        src.sendFeedback(() -> Text.literal("EIV2Spawn npcspawn EX: " + ex), false);
                    }
                    return 1;
                }))
                .then(CommandManager.literal("bossspawn")
                        .then(CommandManager.argument("boss", StringArgumentType.word()).executes(ctx -> {
                            var src = ctx.getSource();
                            var world = src.getServer().getOverworld();
                            String res = world == null ? "no world" : BossManager.forceSpawn(src.getServer(), world, StringArgumentType.getString(ctx, "boss"));
                            final String r = res;
                            src.sendFeedback(() -> Text.literal("EIV2Spawn bossspawn: " + r), true);
                            return 1;
                        })))
                // v83: выдача любого предмета мода себе (оружие/броня/звёзды/рецепты) полным SNBT, как у NPC
                .then(CommandManager.literal("give")
                        .then(CommandManager.argument("item", StringArgumentType.word())
                                .suggests(itemSuggestions())
                                .executes(ctx -> giveSelf(ctx, 1))
                                .then(CommandManager.argument("count", IntegerArgumentType.integer(1, 2304))
                                        .executes(ctx -> giveSelf(ctx, IntegerArgumentType.getInteger(ctx, "count"))))))
                .then(CommandManager.literal("items").executes(ctx -> {
                    String ids = String.join(" ", ItemData.SNBT.keySet().stream().sorted().toList());
                    ctx.getSource().sendFeedback(() -> Text.literal("EIV2Spawn items: " + ids), false);
                    return 1;
                }))
        );
        // v86: действия кастомного экрана NPC (клиент шлёт после клика по кнопкам; права не нужны)
        dispatcher.register(CommandManager.literal("eiv2npc")
                .then(CommandManager.argument("role", StringArgumentType.word())
                        .then(CommandManager.argument("action", StringArgumentType.word())
                                .executes(ctx -> {
                                    try {
                                        var pl = ctx.getSource().getPlayerOrThrow();
                                        NpcManager.performAction(pl, StringArgumentType.getString(ctx, "role"), StringArgumentType.getString(ctx, "action"));
                                        return 1;
                                    } catch (Exception ex) {
                                        return 0;
                                    }
                                }))));
        // дэш по клавише F: клиент шлёт эту команду себе (кулдаун 2 сек на сервере)
        // заточка кликом (клиент шлёт после ЛКМ звездой по предмету): gui <slot> <kind> | hand <kind>
        dispatcher.register(CommandManager.literal("eiv2sharpen")
                .then(CommandManager.literal("gui")
                        .then(CommandManager.argument("slot", IntegerArgumentType.integer(0, 500))
                                .then(CommandManager.argument("kind", IntegerArgumentType.integer(0, 1))
                                        .executes(ctx -> {
                                            try {
                                                var pl = ctx.getSource().getPlayerOrThrow();
                                                return Sharpen.sharpenGui(pl,
                                                        IntegerArgumentType.getInteger(ctx, "slot"),
                                                        IntegerArgumentType.getInteger(ctx, "kind")) ? 1 : 0;
                                            } catch (Exception ex) {
                                                return 0;
                                            }
                                        }))))
                .then(CommandManager.literal("hand")
                        .then(CommandManager.argument("kind", IntegerArgumentType.integer(0, 1))
                                .executes(ctx -> {
                                    try {
                                        var pl = ctx.getSource().getPlayerOrThrow();
                                        return Sharpen.sharpenHand(pl, IntegerArgumentType.getInteger(ctx, "kind")) ? 1 : 0;
                                    } catch (Exception ex) {
                                        return 0;
                                    }
                                }))));
        dispatcher.register(CommandManager.literal("eiv2dash").executes(ctx -> {
            try {
                var player = ctx.getSource().getPlayerOrThrow();
                boolean ok = DashSharpen.tryDash(player);
                return ok ? 1 : 0;
            } catch (Exception ex) {
                return 0;
            }
        }));
    }

    /** v83: автодополнение id предметов для /eiv2spawn give. */
    private static SuggestionProvider<ServerCommandSource> itemSuggestions() {
        return (ctx, builder) -> {
            String rest = builder.getRemaining().toLowerCase(java.util.Locale.ROOT);
            for (String id : ItemData.SNBT.keySet()) {
                if (id.startsWith(rest)) builder.suggest(id);
            }
            return builder.buildFuture();
        };
    }

    /** v83: /eiv2spawn give <item> [count] — себе, полным SNBT из ItemData (как выдаёт NPC). */
    private static int giveSelf(com.mojang.brigadier.context.CommandContext<ServerCommandSource> ctx, int count) {
        var src = ctx.getSource();
        String id = StringArgumentType.getString(ctx, "item");
        try {
            var player = src.getPlayer();
            var world = src.getServer().getOverworld();
            if (world == null || !ItemData.SNBT.containsKey(id)) {
                src.sendFeedback(() -> Text.literal("EIV2Spawn: no item '" + id + "' (список: /eiv2spawn items)"), false);
                return 0;
            }
            NpcManager.giveToPlayer(world, player, id, Math.max(1, count));
            final String msg = "EIV2Spawn: given " + id + " x" + Math.max(1, count);
            src.sendFeedback(() -> Text.literal(msg), true);
            return 1;
        } catch (Exception ex) {
            src.sendFeedback(() -> Text.literal("EIV2Spawn: give needs a player"), false);
            return 0;
        }
    }
}
