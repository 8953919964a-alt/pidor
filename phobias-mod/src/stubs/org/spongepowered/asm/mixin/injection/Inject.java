package org.spongepowered.asm.mixin.injection;

/** Compile-only stub of Sponge Mixin's @Inject. */
public @interface Inject {
    String[] method() default {};

    At[] at() default {};

    boolean cancellable() default false;

    int require() default -1;
}
