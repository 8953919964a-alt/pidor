package org.spongepowered.asm.mixin.injection;

/** Compile-only stub of Sponge Mixin's @ModifyVariable. */
public @interface ModifyVariable {
    String[] method() default {};

    At[] at() default {};

    boolean argsOnly() default false;

    int ordinal() default -1;
}
