package phobias;

import com.mojang.brigadier.Command;
import com.mojang.brigadier.CommandDispatcher;
import com.mojang.brigadier.arguments.IntegerArgumentType;
import com.mojang.brigadier.arguments.StringArgumentType;
import com.mojang.brigadier.context.CommandContext;
import com.mojang.brigadier.exceptions.CommandSyntaxException;
import net.minecraft.command.argument.EntityArgumentType;
import com.mojang.brigadier.builder.LiteralArgumentBuilder;
import com.mojang.brigadier.builder.RequiredArgumentBuilder;
import net.minecraft.server.command.ServerCommandSource;
import net.minecraft.server.network.ServerPlayerEntity;
import net.minecraft.text.Text;

import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.function.Predicate;
import java.util.function.Supplier;

/**
 * /phobia give|remove|list|next|reset|timer commands (ported from OddSense Phobias).
 */
public class PhobiaCommands {

    private static void feedback(final ServerCommandSource source, final String msg) {
        source.sendFeedback(new Supplier<Text>() {
            @Override
            public Text get() {
                return Text.literal(msg);
            }
        }, false);
    }

    private static void error(final ServerCommandSource source, final String msg) {
        source.sendError(Text.literal("§c" + msg));
    }

    private static boolean isOp(ServerCommandSource s) {
        return s.hasPermissionLevel(2);
    }

    public static void register(CommandDispatcher<ServerCommandSource> dispatcher) {
        dispatcher.register(LiteralArgumentBuilder.<ServerCommandSource>literal("phobia")
                // /phobia give <players> <phobia|all|random>
                .then(LiteralArgumentBuilder.<ServerCommandSource>literal("give").requires(new Predicate<ServerCommandSource>() {
                    @Override
                    public boolean test(ServerCommandSource s) {
                        return isOp(s);
                    }
                })
                        .then(RequiredArgumentBuilder.<ServerCommandSource, net.minecraft.command.EntitySelector>argument("players", EntityArgumentType.players())
                                .then(RequiredArgumentBuilder.<ServerCommandSource, String>argument("phobia", StringArgumentType.word())
                                        .executes(new Command<ServerCommandSource>() {
                                            @Override
                                            public int run(CommandContext<ServerCommandSource> ctx) throws CommandSyntaxException {
                                                Collection<ServerPlayerEntity> targets = EntityArgumentType.getPlayers(ctx, "players");
                                                String arg = StringArgumentType.getString(ctx, "phobia");
                                                int count = 0;
                                                for (ServerPlayerEntity p : targets) {
                                                    int gained = giveTo(p, arg, ctx.getSource());
                                                    if (gained > 0) count++;
                                                }
                                                if (count > 0) {
                                                    feedback(ctx.getSource(), "§aDone. " + count + " player(s) updated.");
                                                }
                                                return count;
                                            }
                                        }))))
                // /phobia remove <players> <phobia|all|random>
                .then(LiteralArgumentBuilder.<ServerCommandSource>literal("remove").requires(new Predicate<ServerCommandSource>() {
                    @Override
                    public boolean test(ServerCommandSource s) {
                        return isOp(s);
                    }
                })
                        .then(RequiredArgumentBuilder.<ServerCommandSource, net.minecraft.command.EntitySelector>argument("players", EntityArgumentType.players())
                                .then(RequiredArgumentBuilder.<ServerCommandSource, String>argument("phobia", StringArgumentType.word())
                                        .executes(new Command<ServerCommandSource>() {
                                            @Override
                                            public int run(CommandContext<ServerCommandSource> ctx) throws CommandSyntaxException {
                                                Collection<ServerPlayerEntity> targets = EntityArgumentType.getPlayers(ctx, "players");
                                                String arg = StringArgumentType.getString(ctx, "phobia");
                                                int count = 0;
                                                for (ServerPlayerEntity p : targets) {
                                                    int removed = removeFrom(p, arg, ctx.getSource());
                                                    if (removed > 0) count++;
                                                }
                                                if (count > 0) {
                                                    feedback(ctx.getSource(), "§aDone. " + count + " player(s) updated.");
                                                }
                                                return count;
                                            }
                                        }))))
                // /phobia list <players>
                .then(LiteralArgumentBuilder.<ServerCommandSource>literal("list")
                        .then(RequiredArgumentBuilder.<ServerCommandSource, net.minecraft.command.EntitySelector>argument("players", EntityArgumentType.players())
                                .executes(new Command<ServerCommandSource>() {
                                    @Override
                                    public int run(CommandContext<ServerCommandSource> ctx) throws CommandSyntaxException {
                                        Collection<ServerPlayerEntity> targets = EntityArgumentType.getPlayers(ctx, "players");
                                        for (ServerPlayerEntity p : targets) {
                                            java.util.Set<Phobia> owned = PhobiaManager.getPhobias(p);
                                            PhobiaManager.sendSync(p);
                                            if (owned.isEmpty()) {
                                                feedback(ctx.getSource(), "§e" + p.getName().getString() + " §7has no phobias.");
                                            } else {
                                                StringBuilder sb = new StringBuilder();
                                                sb.append("§e").append(p.getName().getString())
                                                        .append(" §7(").append(owned.size()).append("/30): ");
                                                boolean first = true;
                                                List<Phobia> sorted = new ArrayList<Phobia>(owned);
                                                java.util.Collections.sort(sorted);
                                                for (Phobia ph : sorted) {
                                                    if (!first) sb.append(", ");
                                                    sb.append(ph.getDisplayName());
                                                    first = false;
                                                }
                                                feedback(ctx.getSource(), sb.toString());
                                            }
                                        }
                                        return 1;
                                    }
                                })))
                // /phobia next <players>
                .then(LiteralArgumentBuilder.<ServerCommandSource>literal("next")
                        .then(RequiredArgumentBuilder.<ServerCommandSource, net.minecraft.command.EntitySelector>argument("players", EntityArgumentType.players())
                                .executes(new Command<ServerCommandSource>() {
                                    @Override
                                    public int run(CommandContext<ServerCommandSource> ctx) throws CommandSyntaxException {
                                        Collection<ServerPlayerEntity> targets = EntityArgumentType.getPlayers(ctx, "players");
                                        for (ServerPlayerEntity p : targets) {
                                            Phobia nxt = PhobiaManager.getNext(p);
                                            if (nxt == null) {
                                                feedback(ctx.getSource(), "§e" + p.getName().getString() + " §7has all 30 phobias!");
                                            } else {
                                                feedback(ctx.getSource(), "§eNext phobia for " + p.getName().getString()
                                                        + ": §b" + nxt.getDisplayName() + " §7- " + nxt.getDescription());
                                            }
                                        }
                                        return 1;
                                    }
                                })))
                // /phobia reset
                .then(LiteralArgumentBuilder.<ServerCommandSource>literal("reset").requires(new Predicate<ServerCommandSource>() {
                    @Override
                    public boolean test(ServerCommandSource s) {
                        return isOp(s);
                    }
                }).executes(new Command<ServerCommandSource>() {
                    @Override
                    public int run(CommandContext<ServerCommandSource> ctx) {
                        PhobiaManager.resetAll();
                        feedback(ctx.getSource(), "§aAll phobias have been reset for everyone.");
                        return 1;
                    }
                }))
                // /phobia timer off | /phobia timer <minutes>
                .then(LiteralArgumentBuilder.<ServerCommandSource>literal("timer").requires(new Predicate<ServerCommandSource>() {
                    @Override
                    public boolean test(ServerCommandSource s) {
                        return isOp(s);
                    }
                })
                        .then(LiteralArgumentBuilder.<ServerCommandSource>literal("off").executes(new Command<ServerCommandSource>() {
                            @Override
                            public int run(CommandContext<ServerCommandSource> ctx) {
                                PhobiaManager.setTimerEnabled(false);
                                feedback(ctx.getSource(), "§aPhobia timer turned off. Phobias will no longer be granted automatically.");
                                return 1;
                            }
                        }))
                        .then(RequiredArgumentBuilder.<ServerCommandSource, Integer>argument("minutes", IntegerArgumentType.integer(0, 720))
                                .executes(new Command<ServerCommandSource>() {
                                    @Override
                                    public int run(CommandContext<ServerCommandSource> ctx) {
                                        int minutes = IntegerArgumentType.getInteger(ctx, "minutes");
                                        if (minutes <= 0) {
                                            PhobiaManager.setTimerEnabled(false);
                                            feedback(ctx.getSource(), "§aPhobia timer turned off.");
                                        } else {
                                            PhobiaManager.setTimerMinutes(minutes);
                                            feedback(ctx.getSource(), "§aPlayers will gain a new phobia every " + minutes + " minute(s).");
                                        }
                                        return 1;
                                    }
                                })))
        );
    }

    private static int giveTo(ServerPlayerEntity p, String arg, ServerCommandSource source) {
        String a = arg.trim().toLowerCase();
        if (a.equals("all")) {
            int n = 0;
            for (Phobia ph : Phobia.values()) {
                if (PhobiaManager.addPhobia(p, ph)) n++;
            }
            if (n > 0) {
                feedback(source, "§e" + p.getName().getString() + " §7was given all phobias.");
            } else {
                feedback(source, "§7" + p.getName().getString() + " §7already has all phobias.");
            }
            return n;
        }
        if (a.equals("random")) {
            Phobia ph = PhobiaManager.giveRandom(p);
            if (ph == null) {
                feedback(source, "§7" + p.getName().getString() + " §7already has all 30 phobias.");
                return 0;
            }
            feedback(source, "§e" + p.getName().getString() + " §7gained §b" + ph.getDisplayName());
            return 1;
        }
        Phobia ph = Phobia.fromId(a);
        if (ph == null) {
            error(source, "Unknown phobia '" + arg + "'. Use a phobia name, 'all' or 'random'.");
            return 0;
        }
        if (PhobiaManager.addPhobia(p, ph)) {
            feedback(source, "§e" + p.getName().getString() + " §7gained §b" + ph.getDisplayName());
            return 1;
        }
        feedback(source, "§7" + p.getName().getString() + " §7already has " + ph.getDisplayName() + ".");
        return 0;
    }

    private static int removeFrom(ServerPlayerEntity p, String arg, ServerCommandSource source) {
        String a = arg.trim().toLowerCase();
        if (a.equals("all")) {
            int n = PhobiaManager.getPhobias(p).size();
            PhobiaManager.removeAllPhobias(p);
            feedback(source, "§e" + p.getName().getString() + " §7lost all phobias (" + n + ").");
            return n;
        }
        if (a.equals("random")) {
            Phobia ph = PhobiaManager.removeRandom(p);
            if (ph == null) {
                feedback(source, "§7" + p.getName().getString() + " §7has no phobias to remove.");
                return 0;
            }
            feedback(source, "§e" + p.getName().getString() + " §7lost §b" + ph.getDisplayName());
            return 1;
        }
        Phobia ph = Phobia.fromId(a);
        if (ph == null) {
            error(source, "Unknown phobia '" + arg + "'. Use a phobia name, 'all' or 'random'.");
            return 0;
        }
        if (PhobiaManager.removePhobia(p, ph)) {
            feedback(source, "§e" + p.getName().getString() + " §7lost §b" + ph.getDisplayName());
            return 1;
        }
        feedback(source, "§7" + p.getName().getString() + " §7does not have " + ph.getDisplayName() + ".");
        return 0;
    }
}
