scoreboard players set @s ld_cancer_t 0
execute if score @s ld_cancer_stage matches ..9 run scoreboard players add @s ld_cancer_stage 1
function leafxup:effects/cancer_apply
