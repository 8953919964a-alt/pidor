package org.spongepowered.asm.mixin.injection;

/** Compile-only stub of Sponge Mixin's @At. */
public @interface At {
    String value() default "";

    int ordinal() default -1;
}
