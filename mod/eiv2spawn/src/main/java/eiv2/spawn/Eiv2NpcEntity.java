package eiv2.spawn;

import net.minecraft.entity.EntityType;
import net.minecraft.entity.passive.VillagerEntity;
import net.minecraft.entity.player.PlayerEntity;
import net.minecraft.nbt.NbtCompound;
import net.minecraft.server.network.ServerPlayerEntity;
import net.minecraft.server.world.ServerWorld;
import net.minecraft.util.ActionResult;
import net.minecraft.util.Hand;
import net.minecraft.village.TradeOfferList;
import net.minecraft.world.World;

/**
 * Кастомный житель-NPC: стоит на месте (мозги/цели заморожены), не торгует,
 * ПКМ открывает GUI Эйвара II через NpcManager.
 */
public class Eiv2NpcEntity extends VillagerEntity {
    private static final TradeOfferList NO_OFFERS = new TradeOfferList();

    /** Роль NPC: elder/merchant/trainer/smith/crafter/archivist (сохраняется в NBT). */
    public String role = "";

    public Eiv2NpcEntity(EntityType<? extends VillagerEntity> type, World world) {
        super(type, world);
    }

    @Override
    protected void initGoals() {
        // целей нет: житель не бродит и не убегает
    }

    @Override
    public void tickMovement() {
        // заморожено: мозг жителя не тикает, движения/поиска кровати-рабочего места нет
    }

    @Override
    public ActionResult interactMob(PlayerEntity player, Hand hand) {
        if (hand == Hand.OFF_HAND) return ActionResult.PASS;
        if (getWorld().isClient()) return ActionResult.SUCCESS;
        if (player instanceof ServerPlayerEntity sp && getWorld() instanceof ServerWorld sw) {
            NpcManager.openGuiForEntity(sw, sp, this); // v84: NPC теперь ванильные жители, роль — по тегам
        }
        return ActionResult.SUCCESS;
    }

    /** v78: NPC никогда не деспавнятся (раньше пропадали в спавн-чанках, пока игрок был далеко). */
    @Override
    public boolean isPersistent() {
        return true;
    }

    @Override
    public boolean isPushable() {
        return false;
    }

    @Override
    public TradeOfferList getOffers() {
        return NO_OFFERS;
    }

    @Override
    public void writeCustomDataToNbt(NbtCompound nbt) {
        super.writeCustomDataToNbt(nbt);
        nbt.putString("E2Role", role);
    }

    @Override
    public void readCustomDataFromNbt(NbtCompound nbt) {
        super.readCustomDataFromNbt(nbt);
        if (nbt.contains("E2Role")) role = nbt.getString("E2Role");
    }
}
