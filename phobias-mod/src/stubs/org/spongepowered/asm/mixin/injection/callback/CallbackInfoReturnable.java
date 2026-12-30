package org.spongepowered.asm.mixin.injection.callback;

/** Compile-only stub of Sponge Mixin's CallbackInfoReturnable. */
public abstract class CallbackInfoReturnable<T> extends CallbackInfo {
    public abstract T getReturnValue();

    public abstract void setReturnValue(T value);
}
