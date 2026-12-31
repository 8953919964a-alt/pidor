package eiv2.spawn;

import com.mojang.brigadier.CommandDispatcher;
import com.mojang.brigadier.arguments.IntegerArgumentType;
import com.mojang.brigadier.arguments.StringArgumentType;
import net.minecraft.server.command.CommandManager;
import net.minecraft.server.command.ServerCommandSource;
import net.minecraft.text.Text;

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
                        for (var e : w.iterateEntities()) if (e instanceof Eiv2NpcEntity) npcCount++;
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
                        for (var e : world.iterateEntities()) if (e instanceof Eiv2NpcEntity) cnt++;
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
        );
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
}
