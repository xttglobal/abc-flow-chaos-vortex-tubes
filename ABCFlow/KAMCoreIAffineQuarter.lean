/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIScaledAffineBlock10

import ABCFlow.KAMCoreIAffineContext

set_option autoImplicit false

set_option maxRecDepth 65536

set_option maxHeartbeats 4000000

set_option linter.unusedSimpArgs false

noncomputable section

namespace ABCFlow.KAM.CoreIAffineQuarter

open CoreIAffine CoreIAffineScaled CoreIExactQuarter

open scoped BigOperators

set_option linter.unusedTactic false

set_option linter.unreachableTactic false

def axis1 (x : Fin dimension → ℝ) : Space := ![v93 x, v94 x, v93 x]

theorem axis1_eq (x : Fin dimension → ℝ) :
    axis1 x = CoreIQuarterTensor.axis 1 := by
  ext i
  fin_cases i <;> rfl

def axis2 (x : Fin dimension → ℝ) : Space := ![v93 x, v93 x, v94 x]

theorem axis2_eq (x : Fin dimension → ℝ) :
    axis2 x = CoreIQuarterTensor.axis 2 := by
  ext i
  fin_cases i <;> rfl

def g0 (x : Fin dimension → ℝ) : Space := ![v3 x, v4 x, v5 x]

theorem g0_eq (x : Fin dimension → ℝ) : fwd (C x) (axis1 x) = g0 x := by
  ext i
  fin_cases i <;> simp [g0, axis1, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v93, v94] <;> ring

def g1 (x : Fin dimension → ℝ) : Space := ![v95 x, v4 x, v96 x]

theorem g1_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g0 x) = g1 x := by
  ext i
  fin_cases i <;> simp [g1, g0, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v95, v96, v93, v94] <;> ring

def g2 (x : Fin dimension → ℝ) : Space := ![v101 x, v106 x, v111 x]

theorem g2_eq (x : Fin dimension → ℝ) : bwd (C x) (g1 x) = g2 x := by
  ext i
  fin_cases i <;> simp [g2, g1, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v97, v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109, v110, v111, v93, v94] <;> ring

def g3 (x : Fin dimension → ℝ) : Space := ![v112 x, v113 x, v111 x]

theorem g3_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g2 x) = g3 x := by
  ext i
  fin_cases i <;> simp [g3, g2, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v112, v113, v93, v94] <;> ring

def g4 (x : Fin dimension → ℝ) : Space := ![v118 x, v123 x, v128 x]

theorem g4_eq (x : Fin dimension → ℝ) : fwd (C x) (g3 x) = g4 x := by
  ext i
  fin_cases i <;> simp [g4, g3, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v114, v115, v116, v117, v118, v119, v120, v121, v122, v123, v124, v125, v126, v127, v128, v93, v94] <;> ring

def g5 (x : Fin dimension → ℝ) : Space := ![v129 x, v123 x, v130 x]

theorem g5_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g4 x) = g5 x := by
  ext i
  fin_cases i <;> simp [g5, g4, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v129, v130, v93, v94] <;> ring

def g6 (x : Fin dimension → ℝ) : Space := ![v135 x, v140 x, v145 x]

theorem g6_eq (x : Fin dimension → ℝ) : bwd (C x) (g5 x) = g6 x := by
  ext i
  fin_cases i <;> simp [g6, g5, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v131, v132, v133, v134, v135, v136, v137, v138, v139, v140, v141, v142, v143, v144, v145, v93, v94] <;> ring

def g7 (x : Fin dimension → ℝ) : Space := ![v146 x, v147 x, v145 x]

theorem g7_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g6 x) = g7 x := by
  ext i
  fin_cases i <;> simp [g7, g6, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v146, v147, v93, v94] <;> ring

def g8 (x : Fin dimension → ℝ) : Space := ![v6 x, v7 x, v8 x]

theorem g8_eq (x : Fin dimension → ℝ) : fwd (C x) (axis2 x) = g8 x := by
  ext i
  fin_cases i <;> simp [g8, axis2, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v93, v94] <;> ring

def g9 (x : Fin dimension → ℝ) : Space := ![v148 x, v7 x, v149 x]

theorem g9_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g8 x) = g9 x := by
  ext i
  fin_cases i <;> simp [g9, g8, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v148, v149, v93, v94] <;> ring

def g10 (x : Fin dimension → ℝ) : Space := ![v154 x, v159 x, v164 x]

theorem g10_eq (x : Fin dimension → ℝ) : bwd (C x) (g9 x) = g10 x := by
  ext i
  fin_cases i <;> simp [g10, g9, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v150, v151, v152, v153, v154, v155, v156, v157, v158, v159, v160, v161, v162, v163, v164, v93, v94] <;> ring

def g11 (x : Fin dimension → ℝ) : Space := ![v165 x, v166 x, v164 x]

theorem g11_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g10 x) = g11 x := by
  ext i
  fin_cases i <;> simp [g11, g10, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v165, v166, v93, v94] <;> ring

def g12 (x : Fin dimension → ℝ) : Space := ![v171 x, v176 x, v181 x]

theorem g12_eq (x : Fin dimension → ℝ) : fwd (C x) (g11 x) = g12 x := by
  ext i
  fin_cases i <;> simp [g12, g11, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v167, v168, v169, v170, v171, v172, v173, v174, v175, v176, v177, v178, v179, v180, v181, v93, v94] <;> ring

def g13 (x : Fin dimension → ℝ) : Space := ![v182 x, v176 x, v183 x]

theorem g13_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g12 x) = g13 x := by
  ext i
  fin_cases i <;> simp [g13, g12, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v182, v183, v93, v94] <;> ring

def g14 (x : Fin dimension → ℝ) : Space := ![v188 x, v193 x, v198 x]

theorem g14_eq (x : Fin dimension → ℝ) : bwd (C x) (g13 x) = g14 x := by
  ext i
  fin_cases i <;> simp [g14, g13, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v184, v185, v186, v187, v188, v189, v190, v191, v192, v193, v194, v195, v196, v197, v198, v93, v94] <;> ring

def g15 (x : Fin dimension → ℝ) : Space := ![v199 x, v200 x, v198 x]

theorem g15_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g14 x) = g15 x := by
  ext i
  fin_cases i <;> simp [g15, g14, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v199, v200, v93, v94] <;> ring

def g16 (x : Fin dimension → ℝ) : Space := ![v220 x, v240 x, v260 x]

theorem g16_eq (x : Fin dimension → ℝ) : hess (C x) (g6 x) (g6 x) = g16 x := by
  ext i
  fin_cases i <;> simp [g16, g6, g6, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v201, v202, v203, v204, v205, v206, v207, v208, v209, v210, v211, v212, v213, v214, v215, v216, v217, v218, v219, v220, v221, v222, v223, v224, v225, v226, v227, v228, v229, v230, v231, v232, v233, v234, v235, v236, v237, v238, v239, v240, v241, v242, v243, v244, v245, v246, v247, v248, v249, v250, v251, v252, v253, v254, v255, v256, v257, v258, v259, v260, v93, v94] <;> ring

def g17 (x : Fin dimension → ℝ) : Space := ![v265 x, v270 x, v275 x]

theorem g17_eq (x : Fin dimension → ℝ) : bwd (C x) (g16 x) = g17 x := by
  ext i
  fin_cases i <;> simp [g17, g16, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v261, v262, v263, v264, v265, v266, v267, v268, v269, v270, v271, v272, v273, v274, v275, v93, v94] <;> ring

def g18 (x : Fin dimension → ℝ) : Space := ![v276 x, v277 x, v278 x]

theorem g18_eq (x : Fin dimension → ℝ) : -(g17 x) = g18 x := by
  ext i
  fin_cases i <;> simp [g18, g17, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v276, v277, v278, v93, v94] <;> ring

def g19 (x : Fin dimension → ℝ) : Space := ![v298 x, v318 x, v338 x]

theorem g19_eq (x : Fin dimension → ℝ) : hess (C x) (g3 x) (g3 x) = g19 x := by
  ext i
  fin_cases i <;> simp [g19, g3, g3, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v279, v280, v281, v282, v283, v284, v285, v286, v287, v288, v289, v290, v291, v292, v293, v294, v295, v296, v297, v298, v299, v300, v301, v302, v303, v304, v305, v306, v307, v308, v309, v310, v311, v312, v313, v314, v315, v316, v317, v318, v319, v320, v321, v322, v323, v324, v325, v326, v327, v328, v329, v330, v331, v332, v333, v334, v335, v336, v337, v338, v93, v94] <;> ring

def g20 (x : Fin dimension → ℝ) : Space := ![v339 x, v318 x, v340 x]

theorem g20_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g19 x) = g20 x := by
  ext i
  fin_cases i <;> simp [g20, g19, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v339, v340, v93, v94] <;> ring

def g21 (x : Fin dimension → ℝ) : Space := ![v345 x, v350 x, v355 x]

theorem g21_eq (x : Fin dimension → ℝ) : bwd (C x) (g20 x) = g21 x := by
  ext i
  fin_cases i <;> simp [g21, g20, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v341, v342, v343, v344, v345, v346, v347, v348, v349, v350, v351, v352, v353, v354, v355, v93, v94] <;> ring

def g22 (x : Fin dimension → ℝ) : Space := ![v356 x, v357 x, v358 x]

theorem g22_eq (x : Fin dimension → ℝ) : (g18 x) + (g21 x) = g22 x := by
  ext i
  fin_cases i <;> simp [g22, g18, g21, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v356, v357, v358, v93, v94] <;> ring

def g23 (x : Fin dimension → ℝ) : Space := ![v359 x, v360 x, v358 x]

theorem g23_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g22 x) = g23 x := by
  ext i
  fin_cases i <;> simp [g23, g22, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v359, v360, v93, v94] <;> ring

def g24 (x : Fin dimension → ℝ) : Space := ![v377 x, v394 x, v411 x]

theorem g24_eq (x : Fin dimension → ℝ) : hess (C x) (g2 x) (g2 x) = g24 x := by
  ext i
  fin_cases i <;> simp [g24, g2, g2, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v282, v288, v295, v302, v308, v315, v322, v328, v335, v361, v362, v363, v364, v365, v366, v367, v368, v369, v370, v371, v372, v373, v374, v375, v376, v377, v378, v379, v380, v381, v382, v383, v384, v385, v386, v387, v388, v389, v390, v391, v392, v393, v394, v395, v396, v397, v398, v399, v400, v401, v402, v403, v404, v405, v406, v407, v408, v409, v410, v411, v93, v94] <;> ring

def g25 (x : Fin dimension → ℝ) : Space := ![v416 x, v421 x, v426 x]

theorem g25_eq (x : Fin dimension → ℝ) : bwd (C x) (g24 x) = g25 x := by
  ext i
  fin_cases i <;> simp [g25, g24, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v412, v413, v414, v415, v416, v417, v418, v419, v420, v421, v422, v423, v424, v425, v426, v93, v94] <;> ring

def g26 (x : Fin dimension → ℝ) : Space := ![v427 x, v428 x, v429 x]

theorem g26_eq (x : Fin dimension → ℝ) : -(g25 x) = g26 x := by
  ext i
  fin_cases i <;> simp [g26, g25, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v427, v428, v429, v93, v94] <;> ring

def g27 (x : Fin dimension → ℝ) : Space := ![v54 x, v55 x, v56 x]

theorem g27_eq (x : Fin dimension → ℝ) : hess (C x) (axis1 x) (axis1 x) = g27 x := by
  ext i
  fin_cases i <;> simp [g27, axis1, axis1, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v93, v94] <;> ring

def g28 (x : Fin dimension → ℝ) : Space := ![v430 x, v55 x, v431 x]

theorem g28_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g27 x) = g28 x := by
  ext i
  fin_cases i <;> simp [g28, g27, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v430, v431, v93, v94] <;> ring

def g29 (x : Fin dimension → ℝ) : Space := ![v436 x, v441 x, v446 x]

theorem g29_eq (x : Fin dimension → ℝ) : bwd (C x) (g28 x) = g29 x := by
  ext i
  fin_cases i <;> simp [g29, g28, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v432, v433, v434, v435, v436, v437, v438, v439, v440, v441, v442, v443, v444, v445, v446, v93, v94] <;> ring

def g30 (x : Fin dimension → ℝ) : Space := ![v447 x, v448 x, v449 x]

theorem g30_eq (x : Fin dimension → ℝ) : (g26 x) + (g29 x) = g30 x := by
  ext i
  fin_cases i <;> simp [g30, g26, g29, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v447, v448, v449, v93, v94] <;> ring

def g31 (x : Fin dimension → ℝ) : Space := ![v450 x, v451 x, v449 x]

theorem g31_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g30 x) = g31 x := by
  ext i
  fin_cases i <;> simp [g31, g30, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v450, v451, v93, v94] <;> ring

def g32 (x : Fin dimension → ℝ) : Space := ![v456 x, v461 x, v466 x]

theorem g32_eq (x : Fin dimension → ℝ) : fwd (C x) (g31 x) = g32 x := by
  ext i
  fin_cases i <;> simp [g32, g31, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v452, v453, v454, v455, v456, v457, v458, v459, v460, v461, v462, v463, v464, v465, v466, v93, v94] <;> ring

def g33 (x : Fin dimension → ℝ) : Space := ![v467 x, v461 x, v468 x]

theorem g33_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g32 x) = g33 x := by
  ext i
  fin_cases i <;> simp [g33, g32, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v467, v468, v93, v94] <;> ring

def g34 (x : Fin dimension → ℝ) : Space := ![v473 x, v478 x, v483 x]

theorem g34_eq (x : Fin dimension → ℝ) : bwd (C x) (g33 x) = g34 x := by
  ext i
  fin_cases i <;> simp [g34, g33, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v469, v470, v471, v472, v473, v474, v475, v476, v477, v478, v479, v480, v481, v482, v483, v93, v94] <;> ring

def g35 (x : Fin dimension → ℝ) : Space := ![v484 x, v485 x, v483 x]

theorem g35_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g34 x) = g35 x := by
  ext i
  fin_cases i <;> simp [g35, g34, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v484, v485, v93, v94] <;> ring

def g36 (x : Fin dimension → ℝ) : Space := ![v486 x, v487 x, v488 x]

theorem g36_eq (x : Fin dimension → ℝ) : (g23 x) + (g35 x) = g36 x := by
  ext i
  fin_cases i <;> simp [g36, g23, g35, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v486, v487, v488, v93, v94] <;> ring

def g37 (x : Fin dimension → ℝ) : Space := ![v508 x, v528 x, v548 x]

theorem g37_eq (x : Fin dimension → ℝ) : hess (C x) (g6 x) (g14 x) = g37 x := by
  ext i
  fin_cases i <;> simp [g37, g6, g14, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v489, v490, v491, v492, v493, v494, v495, v496, v497, v498, v499, v500, v501, v502, v503, v504, v505, v506, v507, v508, v509, v510, v511, v512, v513, v514, v515, v516, v517, v518, v519, v520, v521, v522, v523, v524, v525, v526, v527, v528, v529, v530, v531, v532, v533, v534, v535, v536, v537, v538, v539, v540, v541, v542, v543, v544, v545, v546, v547, v548, v93, v94] <;> ring

def g38 (x : Fin dimension → ℝ) : Space := ![v553 x, v558 x, v563 x]

theorem g38_eq (x : Fin dimension → ℝ) : bwd (C x) (g37 x) = g38 x := by
  ext i
  fin_cases i <;> simp [g38, g37, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v549, v550, v551, v552, v553, v554, v555, v556, v557, v558, v559, v560, v561, v562, v563, v93, v94] <;> ring

def g39 (x : Fin dimension → ℝ) : Space := ![v564 x, v565 x, v566 x]

theorem g39_eq (x : Fin dimension → ℝ) : -(g38 x) = g39 x := by
  ext i
  fin_cases i <;> simp [g39, g38, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v564, v565, v566, v93, v94] <;> ring

def g40 (x : Fin dimension → ℝ) : Space := ![v586 x, v606 x, v626 x]

theorem g40_eq (x : Fin dimension → ℝ) : hess (C x) (g3 x) (g11 x) = g40 x := by
  ext i
  fin_cases i <;> simp [g40, g3, g11, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v567, v568, v569, v570, v571, v572, v573, v574, v575, v576, v577, v578, v579, v580, v581, v582, v583, v584, v585, v586, v587, v588, v589, v590, v591, v592, v593, v594, v595, v596, v597, v598, v599, v600, v601, v602, v603, v604, v605, v606, v607, v608, v609, v610, v611, v612, v613, v614, v615, v616, v617, v618, v619, v620, v621, v622, v623, v624, v625, v626, v93, v94] <;> ring

def g41 (x : Fin dimension → ℝ) : Space := ![v627 x, v606 x, v628 x]

theorem g41_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g40 x) = g41 x := by
  ext i
  fin_cases i <;> simp [g41, g40, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v627, v628, v93, v94] <;> ring

def g42 (x : Fin dimension → ℝ) : Space := ![v633 x, v638 x, v643 x]

theorem g42_eq (x : Fin dimension → ℝ) : bwd (C x) (g41 x) = g42 x := by
  ext i
  fin_cases i <;> simp [g42, g41, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v629, v630, v631, v632, v633, v634, v635, v636, v637, v638, v639, v640, v641, v642, v643, v93, v94] <;> ring

def g43 (x : Fin dimension → ℝ) : Space := ![v644 x, v645 x, v646 x]

theorem g43_eq (x : Fin dimension → ℝ) : (g39 x) + (g42 x) = g43 x := by
  ext i
  fin_cases i <;> simp [g43, g39, g42, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v644, v645, v646, v93, v94] <;> ring

def g44 (x : Fin dimension → ℝ) : Space := ![v647 x, v648 x, v646 x]

theorem g44_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g43 x) = g44 x := by
  ext i
  fin_cases i <;> simp [g44, g43, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v647, v648, v93, v94] <;> ring

def g45 (x : Fin dimension → ℝ) : Space := ![v665 x, v682 x, v699 x]

theorem g45_eq (x : Fin dimension → ℝ) : hess (C x) (g2 x) (g10 x) = g45 x := by
  ext i
  fin_cases i <;> simp [g45, g2, g10, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v570, v576, v583, v590, v596, v603, v610, v616, v623, v649, v650, v651, v652, v653, v654, v655, v656, v657, v658, v659, v660, v661, v662, v663, v664, v665, v666, v667, v668, v669, v670, v671, v672, v673, v674, v675, v676, v677, v678, v679, v680, v681, v682, v683, v684, v685, v686, v687, v688, v689, v690, v691, v692, v693, v694, v695, v696, v697, v698, v699, v93, v94] <;> ring

def g46 (x : Fin dimension → ℝ) : Space := ![v704 x, v709 x, v714 x]

theorem g46_eq (x : Fin dimension → ℝ) : bwd (C x) (g45 x) = g46 x := by
  ext i
  fin_cases i <;> simp [g46, g45, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v700, v701, v702, v703, v704, v705, v706, v707, v708, v709, v710, v711, v712, v713, v714, v93, v94] <;> ring

def g47 (x : Fin dimension → ℝ) : Space := ![v715 x, v716 x, v717 x]

theorem g47_eq (x : Fin dimension → ℝ) : -(g46 x) = g47 x := by
  ext i
  fin_cases i <;> simp [g47, g46, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v715, v716, v717, v93, v94] <;> ring

def g48 (x : Fin dimension → ℝ) : Space := ![v57 x, v58 x, v59 x]

theorem g48_eq (x : Fin dimension → ℝ) : hess (C x) (axis1 x) (axis2 x) = g48 x := by
  ext i
  fin_cases i <;> simp [g48, axis1, axis2, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v93, v94] <;> ring

def g49 (x : Fin dimension → ℝ) : Space := ![v718 x, v58 x, v719 x]

theorem g49_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g48 x) = g49 x := by
  ext i
  fin_cases i <;> simp [g49, g48, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v718, v719, v93, v94] <;> ring

def g50 (x : Fin dimension → ℝ) : Space := ![v724 x, v729 x, v734 x]

theorem g50_eq (x : Fin dimension → ℝ) : bwd (C x) (g49 x) = g50 x := by
  ext i
  fin_cases i <;> simp [g50, g49, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v720, v721, v722, v723, v724, v725, v726, v727, v728, v729, v730, v731, v732, v733, v734, v93, v94] <;> ring

def g51 (x : Fin dimension → ℝ) : Space := ![v735 x, v736 x, v737 x]

theorem g51_eq (x : Fin dimension → ℝ) : (g47 x) + (g50 x) = g51 x := by
  ext i
  fin_cases i <;> simp [g51, g47, g50, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v735, v736, v737, v93, v94] <;> ring

def g52 (x : Fin dimension → ℝ) : Space := ![v738 x, v739 x, v737 x]

theorem g52_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g51 x) = g52 x := by
  ext i
  fin_cases i <;> simp [g52, g51, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v738, v739, v93, v94] <;> ring

def g53 (x : Fin dimension → ℝ) : Space := ![v744 x, v749 x, v754 x]

theorem g53_eq (x : Fin dimension → ℝ) : fwd (C x) (g52 x) = g53 x := by
  ext i
  fin_cases i <;> simp [g53, g52, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v740, v741, v742, v743, v744, v745, v746, v747, v748, v749, v750, v751, v752, v753, v754, v93, v94] <;> ring

def g54 (x : Fin dimension → ℝ) : Space := ![v755 x, v749 x, v756 x]

theorem g54_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g53 x) = g54 x := by
  ext i
  fin_cases i <;> simp [g54, g53, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v755, v756, v93, v94] <;> ring

def g55 (x : Fin dimension → ℝ) : Space := ![v761 x, v766 x, v771 x]

theorem g55_eq (x : Fin dimension → ℝ) : bwd (C x) (g54 x) = g55 x := by
  ext i
  fin_cases i <;> simp [g55, g54, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v757, v758, v759, v760, v761, v762, v763, v764, v765, v766, v767, v768, v769, v770, v771, v93, v94] <;> ring

def g56 (x : Fin dimension → ℝ) : Space := ![v772 x, v773 x, v771 x]

theorem g56_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g55 x) = g56 x := by
  ext i
  fin_cases i <;> simp [g56, g55, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v772, v773, v93, v94] <;> ring

def g57 (x : Fin dimension → ℝ) : Space := ![v774 x, v775 x, v776 x]

theorem g57_eq (x : Fin dimension → ℝ) : (g44 x) + (g56 x) = g57 x := by
  ext i
  fin_cases i <;> simp [g57, g44, g56, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v774, v775, v776, v93, v94] <;> ring

def g58 (x : Fin dimension → ℝ) : Space := ![v781 x, v786 x, v791 x]

theorem g58_eq (x : Fin dimension → ℝ) : hess (C x) (g14 x) (g14 x) = g58 x := by
  ext i
  fin_cases i <;> simp [g58, g14, g14, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v489, v490, v491, v492, v493, v495, v496, v497, v498, v499, v502, v503, v504, v505, v506, v509, v510, v511, v512, v513, v515, v516, v517, v518, v519, v522, v523, v524, v525, v526, v529, v530, v531, v532, v533, v535, v536, v537, v538, v539, v542, v543, v544, v545, v546, v777, v778, v779, v780, v781, v782, v783, v784, v785, v786, v787, v788, v789, v790, v791, v93, v94] <;> ring

def g59 (x : Fin dimension → ℝ) : Space := ![v796 x, v801 x, v806 x]

theorem g59_eq (x : Fin dimension → ℝ) : bwd (C x) (g58 x) = g59 x := by
  ext i
  fin_cases i <;> simp [g59, g58, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v792, v793, v794, v795, v796, v797, v798, v799, v800, v801, v802, v803, v804, v805, v806, v93, v94] <;> ring

def g60 (x : Fin dimension → ℝ) : Space := ![v807 x, v808 x, v809 x]

theorem g60_eq (x : Fin dimension → ℝ) : -(g59 x) = g60 x := by
  ext i
  fin_cases i <;> simp [g60, g59, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v807, v808, v809, v93, v94] <;> ring

def g61 (x : Fin dimension → ℝ) : Space := ![v814 x, v819 x, v824 x]

theorem g61_eq (x : Fin dimension → ℝ) : hess (C x) (g11 x) (g11 x) = g61 x := by
  ext i
  fin_cases i <;> simp [g61, g11, g11, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v567, v568, v569, v570, v571, v573, v574, v575, v576, v577, v580, v581, v582, v583, v584, v587, v588, v589, v590, v591, v593, v594, v595, v596, v597, v600, v601, v602, v603, v604, v607, v608, v609, v610, v611, v613, v614, v615, v616, v617, v620, v621, v622, v623, v624, v810, v811, v812, v813, v814, v815, v816, v817, v818, v819, v820, v821, v822, v823, v824, v93, v94] <;> ring

def g62 (x : Fin dimension → ℝ) : Space := ![v825 x, v819 x, v826 x]

theorem g62_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g61 x) = g62 x := by
  ext i
  fin_cases i <;> simp [g62, g61, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v825, v826, v93, v94] <;> ring

def g63 (x : Fin dimension → ℝ) : Space := ![v831 x, v836 x, v841 x]

theorem g63_eq (x : Fin dimension → ℝ) : bwd (C x) (g62 x) = g63 x := by
  ext i
  fin_cases i <;> simp [g63, g62, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v827, v828, v829, v830, v831, v832, v833, v834, v835, v836, v837, v838, v839, v840, v841, v93, v94] <;> ring

def g64 (x : Fin dimension → ℝ) : Space := ![v842 x, v843 x, v844 x]

theorem g64_eq (x : Fin dimension → ℝ) : (g60 x) + (g63 x) = g64 x := by
  ext i
  fin_cases i <;> simp [g64, g60, g63, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v842, v843, v844, v93, v94] <;> ring

def g65 (x : Fin dimension → ℝ) : Space := ![v845 x, v846 x, v844 x]

theorem g65_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g64 x) = g65 x := by
  ext i
  fin_cases i <;> simp [g65, g64, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v845, v846, v93, v94] <;> ring

def g66 (x : Fin dimension → ℝ) : Space := ![v851 x, v856 x, v861 x]

theorem g66_eq (x : Fin dimension → ℝ) : hess (C x) (g10 x) (g10 x) = g66 x := by
  ext i
  fin_cases i <;> simp [g66, g10, g10, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v570, v576, v583, v590, v596, v603, v610, v616, v623, v649, v650, v651, v652, v654, v655, v656, v657, v660, v661, v662, v663, v666, v667, v668, v669, v671, v672, v673, v674, v677, v678, v679, v680, v683, v684, v685, v686, v688, v689, v690, v691, v694, v695, v696, v697, v847, v848, v849, v850, v851, v852, v853, v854, v855, v856, v857, v858, v859, v860, v861, v93, v94] <;> ring

def g67 (x : Fin dimension → ℝ) : Space := ![v866 x, v871 x, v876 x]

theorem g67_eq (x : Fin dimension → ℝ) : bwd (C x) (g66 x) = g67 x := by
  ext i
  fin_cases i <;> simp [g67, g66, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v862, v863, v864, v865, v866, v867, v868, v869, v870, v871, v872, v873, v874, v875, v876, v93, v94] <;> ring

def g68 (x : Fin dimension → ℝ) : Space := ![v877 x, v878 x, v879 x]

theorem g68_eq (x : Fin dimension → ℝ) : -(g67 x) = g68 x := by
  ext i
  fin_cases i <;> simp [g68, g67, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v877, v878, v879, v93, v94] <;> ring

def g69 (x : Fin dimension → ℝ) : Space := ![v60 x, v61 x, v62 x]

theorem g69_eq (x : Fin dimension → ℝ) : hess (C x) (axis2 x) (axis2 x) = g69 x := by
  ext i
  fin_cases i <;> simp [g69, axis2, axis2, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v93, v94] <;> ring

def g70 (x : Fin dimension → ℝ) : Space := ![v880 x, v61 x, v881 x]

theorem g70_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g69 x) = g70 x := by
  ext i
  fin_cases i <;> simp [g70, g69, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v880, v881, v93, v94] <;> ring

def g71 (x : Fin dimension → ℝ) : Space := ![v886 x, v891 x, v896 x]

theorem g71_eq (x : Fin dimension → ℝ) : bwd (C x) (g70 x) = g71 x := by
  ext i
  fin_cases i <;> simp [g71, g70, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v882, v883, v884, v885, v886, v887, v888, v889, v890, v891, v892, v893, v894, v895, v896, v93, v94] <;> ring

def g72 (x : Fin dimension → ℝ) : Space := ![v897 x, v898 x, v899 x]

theorem g72_eq (x : Fin dimension → ℝ) : (g68 x) + (g71 x) = g72 x := by
  ext i
  fin_cases i <;> simp [g72, g68, g71, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v897, v898, v899, v93, v94] <;> ring

def g73 (x : Fin dimension → ℝ) : Space := ![v900 x, v901 x, v899 x]

theorem g73_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g72 x) = g73 x := by
  ext i
  fin_cases i <;> simp [g73, g72, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v900, v901, v93, v94] <;> ring

def g74 (x : Fin dimension → ℝ) : Space := ![v906 x, v911 x, v916 x]

theorem g74_eq (x : Fin dimension → ℝ) : fwd (C x) (g73 x) = g74 x := by
  ext i
  fin_cases i <;> simp [g74, g73, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v902, v903, v904, v905, v906, v907, v908, v909, v910, v911, v912, v913, v914, v915, v916, v93, v94] <;> ring

def g75 (x : Fin dimension → ℝ) : Space := ![v917 x, v911 x, v918 x]

theorem g75_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g74 x) = g75 x := by
  ext i
  fin_cases i <;> simp [g75, g74, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v917, v918, v93, v94] <;> ring

def g76 (x : Fin dimension → ℝ) : Space := ![v923 x, v928 x, v933 x]

theorem g76_eq (x : Fin dimension → ℝ) : bwd (C x) (g75 x) = g76 x := by
  ext i
  fin_cases i <;> simp [g76, g75, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v919, v920, v921, v922, v923, v924, v925, v926, v927, v928, v929, v930, v931, v932, v933, v93, v94] <;> ring

def g77 (x : Fin dimension → ℝ) : Space := ![v934 x, v935 x, v933 x]

theorem g77_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g76 x) = g77 x := by
  ext i
  fin_cases i <;> simp [g77, g76, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v934, v935, v93, v94] <;> ring

def g78 (x : Fin dimension → ℝ) : Space := ![v936 x, v937 x, v938 x]

theorem g78_eq (x : Fin dimension → ℝ) : (g65 x) + (g77 x) = g78 x := by
  ext i
  fin_cases i <;> simp [g78, g65, g77, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v936, v937, v938, v93, v94] <;> ring

def g79 (x : Fin dimension → ℝ) : Space := ![v988 x, v1038 x, v1088 x]

theorem g79_eq (x : Fin dimension → ℝ) : cub (C x) (g6 x) (g6 x) (g6 x) = g79 x := by
  ext i
  fin_cases i <;> simp [g79, g6, g6, g6, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v939, v940, v941, v942, v943, v944, v945, v946, v947, v948, v949, v950, v951, v952, v953, v954, v955, v956, v957, v958, v959, v960, v961, v962, v963, v964, v965, v966, v967, v968, v969, v970, v971, v972, v973, v974, v975, v976, v977, v978, v979, v980, v981, v982, v983, v984, v985, v986, v987, v988, v989, v990, v991, v992, v993, v994, v995, v996, v997, v998, v999, v1000, v1001, v1002, v1003, v1004, v1005, v1006, v1007, v1008, v1009, v1010, v1011, v1012, v1013, v1014, v1015, v1016, v1017, v1018, v1019, v1020, v1021, v1022, v1023, v1024, v1025, v1026, v1027, v1028, v1029, v1030, v1031, v1032, v1033, v1034, v1035, v1036, v1037, v1038, v1039, v1040, v1041, v1042, v1043, v1044, v1045, v1046, v1047, v1048, v1049, v1050, v1051, v1052, v1053, v1054, v1055, v1056, v1057, v1058, v1059, v1060, v1061, v1062, v1063, v1064, v1065, v1066, v1067, v1068, v1069, v1070, v1071, v1072, v1073, v1074, v1075, v1076, v1077, v1078, v1079, v1080, v1081, v1082, v1083, v1084, v1085, v1086, v1087, v1088, v93, v94] <;> ring

def g80 (x : Fin dimension → ℝ) : Space := ![v1093 x, v1098 x, v1103 x]

theorem g80_eq (x : Fin dimension → ℝ) : hess (C x) (g18 x) (g6 x) = g80 x := by
  ext i
  fin_cases i <;> simp [g80, g18, g6, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v201, v202, v203, v204, v205, v207, v208, v209, v210, v211, v214, v215, v216, v217, v218, v221, v222, v223, v224, v225, v227, v228, v229, v230, v231, v234, v235, v236, v237, v238, v241, v242, v243, v244, v245, v247, v248, v249, v250, v251, v254, v255, v256, v257, v258, v1089, v1090, v1091, v1092, v1093, v1094, v1095, v1096, v1097, v1098, v1099, v1100, v1101, v1102, v1103, v93, v94] <;> ring

def g81 (x : Fin dimension → ℝ) : Space := ![v1123 x, v1143 x, v1163 x]

theorem g81_eq (x : Fin dimension → ℝ) : hess (C x) (g6 x) (g18 x) = g81 x := by
  ext i
  fin_cases i <;> simp [g81, g6, g18, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1104, v1105, v1106, v1107, v1108, v1109, v1110, v1111, v1112, v1113, v1114, v1115, v1116, v1117, v1118, v1119, v1120, v1121, v1122, v1123, v1124, v1125, v1126, v1127, v1128, v1129, v1130, v1131, v1132, v1133, v1134, v1135, v1136, v1137, v1138, v1139, v1140, v1141, v1142, v1143, v1144, v1145, v1146, v1147, v1148, v1149, v1150, v1151, v1152, v1153, v1154, v1155, v1156, v1157, v1158, v1159, v1160, v1161, v1162, v1163, v93, v94] <;> ring

def g82 (x : Fin dimension → ℝ) : Space := ![v1164 x, v1165 x, v1166 x]

theorem g82_eq (x : Fin dimension → ℝ) : (g79 x) + (g80 x) = g82 x := by
  ext i
  fin_cases i <;> simp [g82, g79, g80, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1164, v1165, v1166, v93, v94] <;> ring

def g83 (x : Fin dimension → ℝ) : Space := ![v1167 x, v1168 x, v1169 x]

theorem g83_eq (x : Fin dimension → ℝ) : (g82 x) + (g81 x) = g83 x := by
  ext i
  fin_cases i <;> simp [g83, g82, g81, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1167, v1168, v1169, v93, v94] <;> ring

def g84 (x : Fin dimension → ℝ) : Space := ![v1170 x, v1171 x, v1172 x]

theorem g84_eq (x : Fin dimension → ℝ) : (g83 x) + (g81 x) = g84 x := by
  ext i
  fin_cases i <;> simp [g84, g83, g81, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1170, v1171, v1172, v93, v94] <;> ring

def g85 (x : Fin dimension → ℝ) : Space := ![v1177 x, v1182 x, v1187 x]

theorem g85_eq (x : Fin dimension → ℝ) : bwd (C x) (g84 x) = g85 x := by
  ext i
  fin_cases i <;> simp [g85, g84, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1173, v1174, v1175, v1176, v1177, v1178, v1179, v1180, v1181, v1182, v1183, v1184, v1185, v1186, v1187, v93, v94] <;> ring

def g86 (x : Fin dimension → ℝ) : Space := ![v1188 x, v1189 x, v1190 x]

theorem g86_eq (x : Fin dimension → ℝ) : -(g85 x) = g86 x := by
  ext i
  fin_cases i <;> simp [g86, g85, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1188, v1189, v1190, v93, v94] <;> ring

def g87 (x : Fin dimension → ℝ) : Space := ![v1195 x, v1200 x, v1205 x]

theorem g87_eq (x : Fin dimension → ℝ) : hess (C x) (g21 x) (g6 x) = g87 x := by
  ext i
  fin_cases i <;> simp [g87, g21, g6, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v201, v202, v203, v204, v205, v207, v208, v209, v210, v211, v214, v215, v216, v217, v218, v221, v222, v223, v224, v225, v227, v228, v229, v230, v231, v234, v235, v236, v237, v238, v241, v242, v243, v244, v245, v247, v248, v249, v250, v251, v254, v255, v256, v257, v258, v1191, v1192, v1193, v1194, v1195, v1196, v1197, v1198, v1199, v1200, v1201, v1202, v1203, v1204, v1205, v93, v94] <;> ring

def g88 (x : Fin dimension → ℝ) : Space := ![v1210 x, v1215 x, v1220 x]

theorem g88_eq (x : Fin dimension → ℝ) : bwd (C x) (g87 x) = g88 x := by
  ext i
  fin_cases i <;> simp [g88, g87, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1206, v1207, v1208, v1209, v1210, v1211, v1212, v1213, v1214, v1215, v1216, v1217, v1218, v1219, v1220, v93, v94] <;> ring

def g89 (x : Fin dimension → ℝ) : Space := ![v1221 x, v1222 x, v1223 x]

theorem g89_eq (x : Fin dimension → ℝ) : -(g88 x) = g89 x := by
  ext i
  fin_cases i <;> simp [g89, g88, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1221, v1222, v1223, v93, v94] <;> ring

def g90 (x : Fin dimension → ℝ) : Space := ![v1243 x, v1263 x, v1283 x]

theorem g90_eq (x : Fin dimension → ℝ) : hess (C x) (g6 x) (g21 x) = g90 x := by
  ext i
  fin_cases i <;> simp [g90, g6, g21, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1224, v1225, v1226, v1227, v1228, v1229, v1230, v1231, v1232, v1233, v1234, v1235, v1236, v1237, v1238, v1239, v1240, v1241, v1242, v1243, v1244, v1245, v1246, v1247, v1248, v1249, v1250, v1251, v1252, v1253, v1254, v1255, v1256, v1257, v1258, v1259, v1260, v1261, v1262, v1263, v1264, v1265, v1266, v1267, v1268, v1269, v1270, v1271, v1272, v1273, v1274, v1275, v1276, v1277, v1278, v1279, v1280, v1281, v1282, v1283, v93, v94] <;> ring

def g91 (x : Fin dimension → ℝ) : Space := ![v1288 x, v1293 x, v1298 x]

theorem g91_eq (x : Fin dimension → ℝ) : bwd (C x) (g90 x) = g91 x := by
  ext i
  fin_cases i <;> simp [g91, g90, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1284, v1285, v1286, v1287, v1288, v1289, v1290, v1291, v1292, v1293, v1294, v1295, v1296, v1297, v1298, v93, v94] <;> ring

def g92 (x : Fin dimension → ℝ) : Space := ![v1299 x, v1300 x, v1301 x]

theorem g92_eq (x : Fin dimension → ℝ) : -(g91 x) = g92 x := by
  ext i
  fin_cases i <;> simp [g92, g91, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1299, v1300, v1301, v93, v94] <;> ring

def g93 (x : Fin dimension → ℝ) : Space := ![v1351 x, v1401 x, v1451 x]

theorem g93_eq (x : Fin dimension → ℝ) : cub (C x) (g3 x) (g3 x) (g3 x) = g93 x := by
  ext i
  fin_cases i <;> simp [g93, g3, g3, g3, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1302, v1303, v1304, v1305, v1306, v1307, v1308, v1309, v1310, v1311, v1312, v1313, v1314, v1315, v1316, v1317, v1318, v1319, v1320, v1321, v1322, v1323, v1324, v1325, v1326, v1327, v1328, v1329, v1330, v1331, v1332, v1333, v1334, v1335, v1336, v1337, v1338, v1339, v1340, v1341, v1342, v1343, v1344, v1345, v1346, v1347, v1348, v1349, v1350, v1351, v1352, v1353, v1354, v1355, v1356, v1357, v1358, v1359, v1360, v1361, v1362, v1363, v1364, v1365, v1366, v1367, v1368, v1369, v1370, v1371, v1372, v1373, v1374, v1375, v1376, v1377, v1378, v1379, v1380, v1381, v1382, v1383, v1384, v1385, v1386, v1387, v1388, v1389, v1390, v1391, v1392, v1393, v1394, v1395, v1396, v1397, v1398, v1399, v1400, v1401, v1402, v1403, v1404, v1405, v1406, v1407, v1408, v1409, v1410, v1411, v1412, v1413, v1414, v1415, v1416, v1417, v1418, v1419, v1420, v1421, v1422, v1423, v1424, v1425, v1426, v1427, v1428, v1429, v1430, v1431, v1432, v1433, v1434, v1435, v1436, v1437, v1438, v1439, v1440, v1441, v1442, v1443, v1444, v1445, v1446, v1447, v1448, v1449, v1450, v1451, v93, v94] <;> ring

def g94 (x : Fin dimension → ℝ) : Space := ![v1452 x, v1401 x, v1453 x]

theorem g94_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g93 x) = g94 x := by
  ext i
  fin_cases i <;> simp [g94, g93, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1452, v1453, v93, v94] <;> ring

def g95 (x : Fin dimension → ℝ) : Space := ![v1458 x, v1463 x, v1468 x]

theorem g95_eq (x : Fin dimension → ℝ) : bwd (C x) (g94 x) = g95 x := by
  ext i
  fin_cases i <;> simp [g95, g94, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1454, v1455, v1456, v1457, v1458, v1459, v1460, v1461, v1462, v1463, v1464, v1465, v1466, v1467, v1468, v93, v94] <;> ring

def g96 (x : Fin dimension → ℝ) : Space := ![v1469 x, v1470 x, v1471 x]

theorem g96_eq (x : Fin dimension → ℝ) : (g86 x) + (g89 x) = g96 x := by
  ext i
  fin_cases i <;> simp [g96, g86, g89, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1469, v1470, v1471, v93, v94] <;> ring

def g97 (x : Fin dimension → ℝ) : Space := ![v1472 x, v1473 x, v1474 x]

theorem g97_eq (x : Fin dimension → ℝ) : (g96 x) + (g92 x) = g97 x := by
  ext i
  fin_cases i <;> simp [g97, g96, g92, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1472, v1473, v1474, v93, v94] <;> ring

def g98 (x : Fin dimension → ℝ) : Space := ![v1475 x, v1476 x, v1477 x]

theorem g98_eq (x : Fin dimension → ℝ) : (g97 x) + (g92 x) = g98 x := by
  ext i
  fin_cases i <;> simp [g98, g97, g92, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1475, v1476, v1477, v93, v94] <;> ring

def g99 (x : Fin dimension → ℝ) : Space := ![v1478 x, v1479 x, v1480 x]

theorem g99_eq (x : Fin dimension → ℝ) : (g98 x) + (g95 x) = g99 x := by
  ext i
  fin_cases i <;> simp [g99, g98, g95, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1478, v1479, v1480, v93, v94] <;> ring

def g100 (x : Fin dimension → ℝ) : Space := ![v1481 x, v1482 x, v1480 x]

theorem g100_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g99 x) = g100 x := by
  ext i
  fin_cases i <;> simp [g100, g99, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1481, v1482, v93, v94] <;> ring

def g101 (x : Fin dimension → ℝ) : Space := ![v1487 x, v1492 x, v1497 x]

theorem g101_eq (x : Fin dimension → ℝ) : hess (C x) (g34 x) (g6 x) = g101 x := by
  ext i
  fin_cases i <;> simp [g101, g34, g6, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v201, v202, v203, v204, v205, v207, v208, v209, v210, v211, v214, v215, v216, v217, v218, v221, v222, v223, v224, v225, v227, v228, v229, v230, v231, v234, v235, v236, v237, v238, v241, v242, v243, v244, v245, v247, v248, v249, v250, v251, v254, v255, v256, v257, v258, v1483, v1484, v1485, v1486, v1487, v1488, v1489, v1490, v1491, v1492, v1493, v1494, v1495, v1496, v1497, v93, v94] <;> ring

def g102 (x : Fin dimension → ℝ) : Space := ![v1502 x, v1507 x, v1512 x]

theorem g102_eq (x : Fin dimension → ℝ) : bwd (C x) (g101 x) = g102 x := by
  ext i
  fin_cases i <;> simp [g102, g101, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1498, v1499, v1500, v1501, v1502, v1503, v1504, v1505, v1506, v1507, v1508, v1509, v1510, v1511, v1512, v93, v94] <;> ring

def g103 (x : Fin dimension → ℝ) : Space := ![v1513 x, v1514 x, v1515 x]

theorem g103_eq (x : Fin dimension → ℝ) : -(g102 x) = g103 x := by
  ext i
  fin_cases i <;> simp [g103, g102, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1513, v1514, v1515, v93, v94] <;> ring

def g104 (x : Fin dimension → ℝ) : Space := ![v1520 x, v1525 x, v1530 x]

theorem g104_eq (x : Fin dimension → ℝ) : hess (C x) (g31 x) (g3 x) = g104 x := by
  ext i
  fin_cases i <;> simp [g104, g31, g3, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v279, v280, v281, v282, v283, v285, v286, v287, v288, v289, v292, v293, v294, v295, v296, v299, v300, v301, v302, v303, v305, v306, v307, v308, v309, v312, v313, v314, v315, v316, v319, v320, v321, v322, v323, v325, v326, v327, v328, v329, v332, v333, v334, v335, v336, v1516, v1517, v1518, v1519, v1520, v1521, v1522, v1523, v1524, v1525, v1526, v1527, v1528, v1529, v1530, v93, v94] <;> ring

def g105 (x : Fin dimension → ℝ) : Space := ![v1531 x, v1525 x, v1532 x]

theorem g105_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g104 x) = g105 x := by
  ext i
  fin_cases i <;> simp [g105, g104, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1531, v1532, v93, v94] <;> ring

def g106 (x : Fin dimension → ℝ) : Space := ![v1537 x, v1542 x, v1547 x]

theorem g106_eq (x : Fin dimension → ℝ) : bwd (C x) (g105 x) = g106 x := by
  ext i
  fin_cases i <;> simp [g106, g105, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1533, v1534, v1535, v1536, v1537, v1538, v1539, v1540, v1541, v1542, v1543, v1544, v1545, v1546, v1547, v93, v94] <;> ring

def g107 (x : Fin dimension → ℝ) : Space := ![v1548 x, v1549 x, v1550 x]

theorem g107_eq (x : Fin dimension → ℝ) : (g103 x) + (g106 x) = g107 x := by
  ext i
  fin_cases i <;> simp [g107, g103, g106, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1548, v1549, v1550, v93, v94] <;> ring

def g108 (x : Fin dimension → ℝ) : Space := ![v1551 x, v1552 x, v1550 x]

theorem g108_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g107 x) = g108 x := by
  ext i
  fin_cases i <;> simp [g108, g107, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1551, v1552, v93, v94] <;> ring

def g109 (x : Fin dimension → ℝ) : Space := ![v1572 x, v1592 x, v1612 x]

theorem g109_eq (x : Fin dimension → ℝ) : hess (C x) (g6 x) (g34 x) = g109 x := by
  ext i
  fin_cases i <;> simp [g109, g6, g34, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1553, v1554, v1555, v1556, v1557, v1558, v1559, v1560, v1561, v1562, v1563, v1564, v1565, v1566, v1567, v1568, v1569, v1570, v1571, v1572, v1573, v1574, v1575, v1576, v1577, v1578, v1579, v1580, v1581, v1582, v1583, v1584, v1585, v1586, v1587, v1588, v1589, v1590, v1591, v1592, v1593, v1594, v1595, v1596, v1597, v1598, v1599, v1600, v1601, v1602, v1603, v1604, v1605, v1606, v1607, v1608, v1609, v1610, v1611, v1612, v93, v94] <;> ring

def g110 (x : Fin dimension → ℝ) : Space := ![v1617 x, v1622 x, v1627 x]

theorem g110_eq (x : Fin dimension → ℝ) : bwd (C x) (g109 x) = g110 x := by
  ext i
  fin_cases i <;> simp [g110, g109, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1613, v1614, v1615, v1616, v1617, v1618, v1619, v1620, v1621, v1622, v1623, v1624, v1625, v1626, v1627, v93, v94] <;> ring

def g111 (x : Fin dimension → ℝ) : Space := ![v1628 x, v1629 x, v1630 x]

theorem g111_eq (x : Fin dimension → ℝ) : -(g110 x) = g111 x := by
  ext i
  fin_cases i <;> simp [g111, g110, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1628, v1629, v1630, v93, v94] <;> ring

def g112 (x : Fin dimension → ℝ) : Space := ![v1650 x, v1670 x, v1690 x]

theorem g112_eq (x : Fin dimension → ℝ) : hess (C x) (g3 x) (g31 x) = g112 x := by
  ext i
  fin_cases i <;> simp [g112, g3, g31, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1631, v1632, v1633, v1634, v1635, v1636, v1637, v1638, v1639, v1640, v1641, v1642, v1643, v1644, v1645, v1646, v1647, v1648, v1649, v1650, v1651, v1652, v1653, v1654, v1655, v1656, v1657, v1658, v1659, v1660, v1661, v1662, v1663, v1664, v1665, v1666, v1667, v1668, v1669, v1670, v1671, v1672, v1673, v1674, v1675, v1676, v1677, v1678, v1679, v1680, v1681, v1682, v1683, v1684, v1685, v1686, v1687, v1688, v1689, v1690, v93, v94] <;> ring

def g113 (x : Fin dimension → ℝ) : Space := ![v1691 x, v1670 x, v1692 x]

theorem g113_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g112 x) = g113 x := by
  ext i
  fin_cases i <;> simp [g113, g112, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1691, v1692, v93, v94] <;> ring

def g114 (x : Fin dimension → ℝ) : Space := ![v1697 x, v1702 x, v1707 x]

theorem g114_eq (x : Fin dimension → ℝ) : bwd (C x) (g113 x) = g114 x := by
  ext i
  fin_cases i <;> simp [g114, g113, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1693, v1694, v1695, v1696, v1697, v1698, v1699, v1700, v1701, v1702, v1703, v1704, v1705, v1706, v1707, v93, v94] <;> ring

def g115 (x : Fin dimension → ℝ) : Space := ![v1708 x, v1709 x, v1710 x]

theorem g115_eq (x : Fin dimension → ℝ) : (g111 x) + (g114 x) = g115 x := by
  ext i
  fin_cases i <;> simp [g115, g111, g114, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1708, v1709, v1710, v93, v94] <;> ring

def g116 (x : Fin dimension → ℝ) : Space := ![v1711 x, v1712 x, v1710 x]

theorem g116_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g115 x) = g116 x := by
  ext i
  fin_cases i <;> simp [g116, g115, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1711, v1712, v93, v94] <;> ring

def g117 (x : Fin dimension → ℝ) : Space := ![v1756 x, v1800 x, v1844 x]

theorem g117_eq (x : Fin dimension → ℝ) : cub (C x) (g2 x) (g2 x) (g2 x) = g117 x := by
  ext i
  fin_cases i <;> simp [g117, g2, g2, g2, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1305, v1311, v1318, v1327, v1334, v1346, v1355, v1361, v1368, v1377, v1384, v1396, v1405, v1411, v1418, v1427, v1434, v1446, v1713, v1714, v1715, v1716, v1717, v1718, v1719, v1720, v1721, v1722, v1723, v1724, v1725, v1726, v1727, v1728, v1729, v1730, v1731, v1732, v1733, v1734, v1735, v1736, v1737, v1738, v1739, v1740, v1741, v1742, v1743, v1744, v1745, v1746, v1747, v1748, v1749, v1750, v1751, v1752, v1753, v1754, v1755, v1756, v1757, v1758, v1759, v1760, v1761, v1762, v1763, v1764, v1765, v1766, v1767, v1768, v1769, v1770, v1771, v1772, v1773, v1774, v1775, v1776, v1777, v1778, v1779, v1780, v1781, v1782, v1783, v1784, v1785, v1786, v1787, v1788, v1789, v1790, v1791, v1792, v1793, v1794, v1795, v1796, v1797, v1798, v1799, v1800, v1801, v1802, v1803, v1804, v1805, v1806, v1807, v1808, v1809, v1810, v1811, v1812, v1813, v1814, v1815, v1816, v1817, v1818, v1819, v1820, v1821, v1822, v1823, v1824, v1825, v1826, v1827, v1828, v1829, v1830, v1831, v1832, v1833, v1834, v1835, v1836, v1837, v1838, v1839, v1840, v1841, v1842, v1843, v1844, v93, v94] <;> ring

def g118 (x : Fin dimension → ℝ) : Space := ![v1849 x, v1854 x, v1859 x]

theorem g118_eq (x : Fin dimension → ℝ) : hess (C x) (g26 x) (g2 x) = g118 x := by
  ext i
  fin_cases i <;> simp [g118, g26, g2, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v282, v288, v295, v302, v308, v315, v322, v328, v335, v361, v362, v363, v364, v366, v367, v368, v369, v372, v373, v374, v375, v378, v379, v380, v381, v383, v384, v385, v386, v389, v390, v391, v392, v395, v396, v397, v398, v400, v401, v402, v403, v406, v407, v408, v409, v1845, v1846, v1847, v1848, v1849, v1850, v1851, v1852, v1853, v1854, v1855, v1856, v1857, v1858, v1859, v93, v94] <;> ring

def g119 (x : Fin dimension → ℝ) : Space := ![v1879 x, v1899 x, v1919 x]

theorem g119_eq (x : Fin dimension → ℝ) : hess (C x) (g2 x) (g26 x) = g119 x := by
  ext i
  fin_cases i <;> simp [g119, g2, g26, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1860, v1861, v1862, v1863, v1864, v1865, v1866, v1867, v1868, v1869, v1870, v1871, v1872, v1873, v1874, v1875, v1876, v1877, v1878, v1879, v1880, v1881, v1882, v1883, v1884, v1885, v1886, v1887, v1888, v1889, v1890, v1891, v1892, v1893, v1894, v1895, v1896, v1897, v1898, v1899, v1900, v1901, v1902, v1903, v1904, v1905, v1906, v1907, v1908, v1909, v1910, v1911, v1912, v1913, v1914, v1915, v1916, v1917, v1918, v1919, v93, v94] <;> ring

def g120 (x : Fin dimension → ℝ) : Space := ![v1920 x, v1921 x, v1922 x]

theorem g120_eq (x : Fin dimension → ℝ) : (g117 x) + (g118 x) = g120 x := by
  ext i
  fin_cases i <;> simp [g120, g117, g118, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1920, v1921, v1922, v93, v94] <;> ring

def g121 (x : Fin dimension → ℝ) : Space := ![v1923 x, v1924 x, v1925 x]

theorem g121_eq (x : Fin dimension → ℝ) : (g120 x) + (g119 x) = g121 x := by
  ext i
  fin_cases i <;> simp [g121, g120, g119, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1923, v1924, v1925, v93, v94] <;> ring

def g122 (x : Fin dimension → ℝ) : Space := ![v1926 x, v1927 x, v1928 x]

theorem g122_eq (x : Fin dimension → ℝ) : (g121 x) + (g119 x) = g122 x := by
  ext i
  fin_cases i <;> simp [g122, g121, g119, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1926, v1927, v1928, v93, v94] <;> ring

def g123 (x : Fin dimension → ℝ) : Space := ![v1933 x, v1938 x, v1943 x]

theorem g123_eq (x : Fin dimension → ℝ) : bwd (C x) (g122 x) = g123 x := by
  ext i
  fin_cases i <;> simp [g123, g122, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1929, v1930, v1931, v1932, v1933, v1934, v1935, v1936, v1937, v1938, v1939, v1940, v1941, v1942, v1943, v93, v94] <;> ring

def g124 (x : Fin dimension → ℝ) : Space := ![v1944 x, v1945 x, v1946 x]

theorem g124_eq (x : Fin dimension → ℝ) : -(g123 x) = g124 x := by
  ext i
  fin_cases i <;> simp [g124, g123, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1944, v1945, v1946, v93, v94] <;> ring

def g125 (x : Fin dimension → ℝ) : Space := ![v1951 x, v1956 x, v1961 x]

theorem g125_eq (x : Fin dimension → ℝ) : hess (C x) (g29 x) (g2 x) = g125 x := by
  ext i
  fin_cases i <;> simp [g125, g29, g2, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v282, v288, v295, v302, v308, v315, v322, v328, v335, v361, v362, v363, v364, v366, v367, v368, v369, v372, v373, v374, v375, v378, v379, v380, v381, v383, v384, v385, v386, v389, v390, v391, v392, v395, v396, v397, v398, v400, v401, v402, v403, v406, v407, v408, v409, v1947, v1948, v1949, v1950, v1951, v1952, v1953, v1954, v1955, v1956, v1957, v1958, v1959, v1960, v1961, v93, v94] <;> ring

def g126 (x : Fin dimension → ℝ) : Space := ![v1966 x, v1971 x, v1976 x]

theorem g126_eq (x : Fin dimension → ℝ) : bwd (C x) (g125 x) = g126 x := by
  ext i
  fin_cases i <;> simp [g126, g125, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1962, v1963, v1964, v1965, v1966, v1967, v1968, v1969, v1970, v1971, v1972, v1973, v1974, v1975, v1976, v93, v94] <;> ring

def g127 (x : Fin dimension → ℝ) : Space := ![v1977 x, v1978 x, v1979 x]

theorem g127_eq (x : Fin dimension → ℝ) : -(g126 x) = g127 x := by
  ext i
  fin_cases i <;> simp [g127, g126, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1977, v1978, v1979, v93, v94] <;> ring

def g128 (x : Fin dimension → ℝ) : Space := ![v1999 x, v2019 x, v2039 x]

theorem g128_eq (x : Fin dimension → ℝ) : hess (C x) (g2 x) (g29 x) = g128 x := by
  ext i
  fin_cases i <;> simp [g128, g2, g29, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v1980, v1981, v1982, v1983, v1984, v1985, v1986, v1987, v1988, v1989, v1990, v1991, v1992, v1993, v1994, v1995, v1996, v1997, v1998, v1999, v2000, v2001, v2002, v2003, v2004, v2005, v2006, v2007, v2008, v2009, v2010, v2011, v2012, v2013, v2014, v2015, v2016, v2017, v2018, v2019, v2020, v2021, v2022, v2023, v2024, v2025, v2026, v2027, v2028, v2029, v2030, v2031, v2032, v2033, v2034, v2035, v2036, v2037, v2038, v2039, v93, v94] <;> ring

def g129 (x : Fin dimension → ℝ) : Space := ![v2044 x, v2049 x, v2054 x]

theorem g129_eq (x : Fin dimension → ℝ) : bwd (C x) (g128 x) = g129 x := by
  ext i
  fin_cases i <;> simp [g129, g128, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2040, v2041, v2042, v2043, v2044, v2045, v2046, v2047, v2048, v2049, v2050, v2051, v2052, v2053, v2054, v93, v94] <;> ring

def g130 (x : Fin dimension → ℝ) : Space := ![v2055 x, v2056 x, v2057 x]

theorem g130_eq (x : Fin dimension → ℝ) : -(g129 x) = g130 x := by
  ext i
  fin_cases i <;> simp [g130, g129, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2055, v2056, v2057, v93, v94] <;> ring

def g131 (x : Fin dimension → ℝ) : Space := ![v81 x, v82 x, v83 x]

theorem g131_eq (x : Fin dimension → ℝ) : cub (C x) (axis1 x) (axis1 x) (axis1 x) = g131 x := by
  ext i
  fin_cases i <;> simp [g131, axis1, axis1, axis1, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v93, v94] <;> ring

def g132 (x : Fin dimension → ℝ) : Space := ![v2058 x, v82 x, v2059 x]

theorem g132_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g131 x) = g132 x := by
  ext i
  fin_cases i <;> simp [g132, g131, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2058, v2059, v93, v94] <;> ring

def g133 (x : Fin dimension → ℝ) : Space := ![v2064 x, v2069 x, v2074 x]

theorem g133_eq (x : Fin dimension → ℝ) : bwd (C x) (g132 x) = g133 x := by
  ext i
  fin_cases i <;> simp [g133, g132, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2060, v2061, v2062, v2063, v2064, v2065, v2066, v2067, v2068, v2069, v2070, v2071, v2072, v2073, v2074, v93, v94] <;> ring

def g134 (x : Fin dimension → ℝ) : Space := ![v2075 x, v2076 x, v2077 x]

theorem g134_eq (x : Fin dimension → ℝ) : (g124 x) + (g127 x) = g134 x := by
  ext i
  fin_cases i <;> simp [g134, g124, g127, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2075, v2076, v2077, v93, v94] <;> ring

def g135 (x : Fin dimension → ℝ) : Space := ![v2078 x, v2079 x, v2080 x]

theorem g135_eq (x : Fin dimension → ℝ) : (g134 x) + (g130 x) = g135 x := by
  ext i
  fin_cases i <;> simp [g135, g134, g130, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2078, v2079, v2080, v93, v94] <;> ring

def g136 (x : Fin dimension → ℝ) : Space := ![v2081 x, v2082 x, v2083 x]

theorem g136_eq (x : Fin dimension → ℝ) : (g135 x) + (g130 x) = g136 x := by
  ext i
  fin_cases i <;> simp [g136, g135, g130, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2081, v2082, v2083, v93, v94] <;> ring

def g137 (x : Fin dimension → ℝ) : Space := ![v2084 x, v2085 x, v2086 x]

theorem g137_eq (x : Fin dimension → ℝ) : (g136 x) + (g133 x) = g137 x := by
  ext i
  fin_cases i <;> simp [g137, g136, g133, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2084, v2085, v2086, v93, v94] <;> ring

def g138 (x : Fin dimension → ℝ) : Space := ![v2087 x, v2088 x, v2086 x]

theorem g138_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g137 x) = g138 x := by
  ext i
  fin_cases i <;> simp [g138, g137, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2087, v2088, v93, v94] <;> ring

def g139 (x : Fin dimension → ℝ) : Space := ![v2093 x, v2098 x, v2103 x]

theorem g139_eq (x : Fin dimension → ℝ) : fwd (C x) (g138 x) = g139 x := by
  ext i
  fin_cases i <;> simp [g139, g138, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2089, v2090, v2091, v2092, v2093, v2094, v2095, v2096, v2097, v2098, v2099, v2100, v2101, v2102, v2103, v93, v94] <;> ring

def g140 (x : Fin dimension → ℝ) : Space := ![v2104 x, v2098 x, v2105 x]

theorem g140_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g139 x) = g140 x := by
  ext i
  fin_cases i <;> simp [g140, g139, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2104, v2105, v93, v94] <;> ring

def g141 (x : Fin dimension → ℝ) : Space := ![v2110 x, v2115 x, v2120 x]

theorem g141_eq (x : Fin dimension → ℝ) : bwd (C x) (g140 x) = g141 x := by
  ext i
  fin_cases i <;> simp [g141, g140, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2106, v2107, v2108, v2109, v2110, v2111, v2112, v2113, v2114, v2115, v2116, v2117, v2118, v2119, v2120, v93, v94] <;> ring

def g142 (x : Fin dimension → ℝ) : Space := ![v2121 x, v2122 x, v2120 x]

theorem g142_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g141 x) = g142 x := by
  ext i
  fin_cases i <;> simp [g142, g141, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2121, v2122, v93, v94] <;> ring

def g143 (x : Fin dimension → ℝ) : Space := ![v2123 x, v2124 x, v2125 x]

theorem g143_eq (x : Fin dimension → ℝ) : (g100 x) + (g108 x) = g143 x := by
  ext i
  fin_cases i <;> simp [g143, g100, g108, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2123, v2124, v2125, v93, v94] <;> ring

def g144 (x : Fin dimension → ℝ) : Space := ![v2126 x, v2127 x, v2128 x]

theorem g144_eq (x : Fin dimension → ℝ) : (g143 x) + (g116 x) = g144 x := by
  ext i
  fin_cases i <;> simp [g144, g143, g116, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2126, v2127, v2128, v93, v94] <;> ring

def g145 (x : Fin dimension → ℝ) : Space := ![v2129 x, v2130 x, v2131 x]

theorem g145_eq (x : Fin dimension → ℝ) : (g144 x) + (g116 x) = g145 x := by
  ext i
  fin_cases i <;> simp [g145, g144, g116, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2129, v2130, v2131, v93, v94] <;> ring

def g146 (x : Fin dimension → ℝ) : Space := ![v2132 x, v2133 x, v2134 x]

theorem g146_eq (x : Fin dimension → ℝ) : (g145 x) + (g142 x) = g146 x := by
  ext i
  fin_cases i <;> simp [g146, g145, g142, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2132, v2133, v2134, v93, v94] <;> ring

def g147 (x : Fin dimension → ℝ) : Space := ![v2184 x, v2234 x, v2284 x]

theorem g147_eq (x : Fin dimension → ℝ) : cub (C x) (g6 x) (g6 x) (g14 x) = g147 x := by
  ext i
  fin_cases i <;> simp [g147, g6, g6, g14, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2135, v2136, v2137, v2138, v2139, v2140, v2141, v2142, v2143, v2144, v2145, v2146, v2147, v2148, v2149, v2150, v2151, v2152, v2153, v2154, v2155, v2156, v2157, v2158, v2159, v2160, v2161, v2162, v2163, v2164, v2165, v2166, v2167, v2168, v2169, v2170, v2171, v2172, v2173, v2174, v2175, v2176, v2177, v2178, v2179, v2180, v2181, v2182, v2183, v2184, v2185, v2186, v2187, v2188, v2189, v2190, v2191, v2192, v2193, v2194, v2195, v2196, v2197, v2198, v2199, v2200, v2201, v2202, v2203, v2204, v2205, v2206, v2207, v2208, v2209, v2210, v2211, v2212, v2213, v2214, v2215, v2216, v2217, v2218, v2219, v2220, v2221, v2222, v2223, v2224, v2225, v2226, v2227, v2228, v2229, v2230, v2231, v2232, v2233, v2234, v2235, v2236, v2237, v2238, v2239, v2240, v2241, v2242, v2243, v2244, v2245, v2246, v2247, v2248, v2249, v2250, v2251, v2252, v2253, v2254, v2255, v2256, v2257, v2258, v2259, v2260, v2261, v2262, v2263, v2264, v2265, v2266, v2267, v2268, v2269, v2270, v2271, v2272, v2273, v2274, v2275, v2276, v2277, v2278, v2279, v2280, v2281, v2282, v2283, v2284, v93, v94] <;> ring

def g148 (x : Fin dimension → ℝ) : Space := ![v2289 x, v2294 x, v2299 x]

theorem g148_eq (x : Fin dimension → ℝ) : hess (C x) (g18 x) (g14 x) = g148 x := by
  ext i
  fin_cases i <;> simp [g148, g18, g14, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v489, v490, v491, v492, v493, v495, v496, v497, v498, v499, v502, v503, v504, v505, v506, v509, v510, v511, v512, v513, v515, v516, v517, v518, v519, v522, v523, v524, v525, v526, v529, v530, v531, v532, v533, v535, v536, v537, v538, v539, v542, v543, v544, v545, v546, v2285, v2286, v2287, v2288, v2289, v2290, v2291, v2292, v2293, v2294, v2295, v2296, v2297, v2298, v2299, v93, v94] <;> ring

def g149 (x : Fin dimension → ℝ) : Space := ![v2319 x, v2339 x, v2359 x]

theorem g149_eq (x : Fin dimension → ℝ) : hess (C x) (g6 x) (g39 x) = g149 x := by
  ext i
  fin_cases i <;> simp [g149, g6, g39, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2300, v2301, v2302, v2303, v2304, v2305, v2306, v2307, v2308, v2309, v2310, v2311, v2312, v2313, v2314, v2315, v2316, v2317, v2318, v2319, v2320, v2321, v2322, v2323, v2324, v2325, v2326, v2327, v2328, v2329, v2330, v2331, v2332, v2333, v2334, v2335, v2336, v2337, v2338, v2339, v2340, v2341, v2342, v2343, v2344, v2345, v2346, v2347, v2348, v2349, v2350, v2351, v2352, v2353, v2354, v2355, v2356, v2357, v2358, v2359, v93, v94] <;> ring

def g150 (x : Fin dimension → ℝ) : Space := ![v2360 x, v2361 x, v2362 x]

theorem g150_eq (x : Fin dimension → ℝ) : (g147 x) + (g148 x) = g150 x := by
  ext i
  fin_cases i <;> simp [g150, g147, g148, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2360, v2361, v2362, v93, v94] <;> ring

def g151 (x : Fin dimension → ℝ) : Space := ![v2363 x, v2364 x, v2365 x]

theorem g151_eq (x : Fin dimension → ℝ) : (g150 x) + (g149 x) = g151 x := by
  ext i
  fin_cases i <;> simp [g151, g150, g149, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2363, v2364, v2365, v93, v94] <;> ring

def g152 (x : Fin dimension → ℝ) : Space := ![v2366 x, v2367 x, v2368 x]

theorem g152_eq (x : Fin dimension → ℝ) : (g151 x) + (g149 x) = g152 x := by
  ext i
  fin_cases i <;> simp [g152, g151, g149, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2366, v2367, v2368, v93, v94] <;> ring

def g153 (x : Fin dimension → ℝ) : Space := ![v2373 x, v2378 x, v2383 x]

theorem g153_eq (x : Fin dimension → ℝ) : bwd (C x) (g152 x) = g153 x := by
  ext i
  fin_cases i <;> simp [g153, g152, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2369, v2370, v2371, v2372, v2373, v2374, v2375, v2376, v2377, v2378, v2379, v2380, v2381, v2382, v2383, v93, v94] <;> ring

def g154 (x : Fin dimension → ℝ) : Space := ![v2384 x, v2385 x, v2386 x]

theorem g154_eq (x : Fin dimension → ℝ) : -(g153 x) = g154 x := by
  ext i
  fin_cases i <;> simp [g154, g153, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2384, v2385, v2386, v93, v94] <;> ring

def g155 (x : Fin dimension → ℝ) : Space := ![v2391 x, v2396 x, v2401 x]

theorem g155_eq (x : Fin dimension → ℝ) : hess (C x) (g21 x) (g14 x) = g155 x := by
  ext i
  fin_cases i <;> simp [g155, g21, g14, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v489, v490, v491, v492, v493, v495, v496, v497, v498, v499, v502, v503, v504, v505, v506, v509, v510, v511, v512, v513, v515, v516, v517, v518, v519, v522, v523, v524, v525, v526, v529, v530, v531, v532, v533, v535, v536, v537, v538, v539, v542, v543, v544, v545, v546, v2387, v2388, v2389, v2390, v2391, v2392, v2393, v2394, v2395, v2396, v2397, v2398, v2399, v2400, v2401, v93, v94] <;> ring

def g156 (x : Fin dimension → ℝ) : Space := ![v2406 x, v2411 x, v2416 x]

theorem g156_eq (x : Fin dimension → ℝ) : bwd (C x) (g155 x) = g156 x := by
  ext i
  fin_cases i <;> simp [g156, g155, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2402, v2403, v2404, v2405, v2406, v2407, v2408, v2409, v2410, v2411, v2412, v2413, v2414, v2415, v2416, v93, v94] <;> ring

def g157 (x : Fin dimension → ℝ) : Space := ![v2417 x, v2418 x, v2419 x]

theorem g157_eq (x : Fin dimension → ℝ) : -(g156 x) = g157 x := by
  ext i
  fin_cases i <;> simp [g157, g156, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2417, v2418, v2419, v93, v94] <;> ring

def g158 (x : Fin dimension → ℝ) : Space := ![v2439 x, v2459 x, v2479 x]

theorem g158_eq (x : Fin dimension → ℝ) : hess (C x) (g6 x) (g42 x) = g158 x := by
  ext i
  fin_cases i <;> simp [g158, g6, g42, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2420, v2421, v2422, v2423, v2424, v2425, v2426, v2427, v2428, v2429, v2430, v2431, v2432, v2433, v2434, v2435, v2436, v2437, v2438, v2439, v2440, v2441, v2442, v2443, v2444, v2445, v2446, v2447, v2448, v2449, v2450, v2451, v2452, v2453, v2454, v2455, v2456, v2457, v2458, v2459, v2460, v2461, v2462, v2463, v2464, v2465, v2466, v2467, v2468, v2469, v2470, v2471, v2472, v2473, v2474, v2475, v2476, v2477, v2478, v2479, v93, v94] <;> ring

def g159 (x : Fin dimension → ℝ) : Space := ![v2484 x, v2489 x, v2494 x]

theorem g159_eq (x : Fin dimension → ℝ) : bwd (C x) (g158 x) = g159 x := by
  ext i
  fin_cases i <;> simp [g159, g158, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2480, v2481, v2482, v2483, v2484, v2485, v2486, v2487, v2488, v2489, v2490, v2491, v2492, v2493, v2494, v93, v94] <;> ring

def g160 (x : Fin dimension → ℝ) : Space := ![v2495 x, v2496 x, v2497 x]

theorem g160_eq (x : Fin dimension → ℝ) : -(g159 x) = g160 x := by
  ext i
  fin_cases i <;> simp [g160, g159, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2495, v2496, v2497, v93, v94] <;> ring

def g161 (x : Fin dimension → ℝ) : Space := ![v2547 x, v2597 x, v2647 x]

theorem g161_eq (x : Fin dimension → ℝ) : cub (C x) (g3 x) (g3 x) (g11 x) = g161 x := by
  ext i
  fin_cases i <;> simp [g161, g3, g3, g11, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2498, v2499, v2500, v2501, v2502, v2503, v2504, v2505, v2506, v2507, v2508, v2509, v2510, v2511, v2512, v2513, v2514, v2515, v2516, v2517, v2518, v2519, v2520, v2521, v2522, v2523, v2524, v2525, v2526, v2527, v2528, v2529, v2530, v2531, v2532, v2533, v2534, v2535, v2536, v2537, v2538, v2539, v2540, v2541, v2542, v2543, v2544, v2545, v2546, v2547, v2548, v2549, v2550, v2551, v2552, v2553, v2554, v2555, v2556, v2557, v2558, v2559, v2560, v2561, v2562, v2563, v2564, v2565, v2566, v2567, v2568, v2569, v2570, v2571, v2572, v2573, v2574, v2575, v2576, v2577, v2578, v2579, v2580, v2581, v2582, v2583, v2584, v2585, v2586, v2587, v2588, v2589, v2590, v2591, v2592, v2593, v2594, v2595, v2596, v2597, v2598, v2599, v2600, v2601, v2602, v2603, v2604, v2605, v2606, v2607, v2608, v2609, v2610, v2611, v2612, v2613, v2614, v2615, v2616, v2617, v2618, v2619, v2620, v2621, v2622, v2623, v2624, v2625, v2626, v2627, v2628, v2629, v2630, v2631, v2632, v2633, v2634, v2635, v2636, v2637, v2638, v2639, v2640, v2641, v2642, v2643, v2644, v2645, v2646, v2647, v93, v94] <;> ring

def g162 (x : Fin dimension → ℝ) : Space := ![v2648 x, v2597 x, v2649 x]

theorem g162_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g161 x) = g162 x := by
  ext i
  fin_cases i <;> simp [g162, g161, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2648, v2649, v93, v94] <;> ring

def g163 (x : Fin dimension → ℝ) : Space := ![v2654 x, v2659 x, v2664 x]

theorem g163_eq (x : Fin dimension → ℝ) : bwd (C x) (g162 x) = g163 x := by
  ext i
  fin_cases i <;> simp [g163, g162, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2650, v2651, v2652, v2653, v2654, v2655, v2656, v2657, v2658, v2659, v2660, v2661, v2662, v2663, v2664, v93, v94] <;> ring

def g164 (x : Fin dimension → ℝ) : Space := ![v2665 x, v2666 x, v2667 x]

theorem g164_eq (x : Fin dimension → ℝ) : (g154 x) + (g157 x) = g164 x := by
  ext i
  fin_cases i <;> simp [g164, g154, g157, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2665, v2666, v2667, v93, v94] <;> ring

def g165 (x : Fin dimension → ℝ) : Space := ![v2668 x, v2669 x, v2670 x]

theorem g165_eq (x : Fin dimension → ℝ) : (g164 x) + (g160 x) = g165 x := by
  ext i
  fin_cases i <;> simp [g165, g164, g160, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2668, v2669, v2670, v93, v94] <;> ring

def g166 (x : Fin dimension → ℝ) : Space := ![v2671 x, v2672 x, v2673 x]

theorem g166_eq (x : Fin dimension → ℝ) : (g165 x) + (g160 x) = g166 x := by
  ext i
  fin_cases i <;> simp [g166, g165, g160, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2671, v2672, v2673, v93, v94] <;> ring

def g167 (x : Fin dimension → ℝ) : Space := ![v2674 x, v2675 x, v2676 x]

theorem g167_eq (x : Fin dimension → ℝ) : (g166 x) + (g163 x) = g167 x := by
  ext i
  fin_cases i <;> simp [g167, g166, g163, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2674, v2675, v2676, v93, v94] <;> ring

def g168 (x : Fin dimension → ℝ) : Space := ![v2677 x, v2678 x, v2676 x]

theorem g168_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g167 x) = g168 x := by
  ext i
  fin_cases i <;> simp [g168, g167, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2677, v2678, v93, v94] <;> ring

def g169 (x : Fin dimension → ℝ) : Space := ![v2683 x, v2688 x, v2693 x]

theorem g169_eq (x : Fin dimension → ℝ) : hess (C x) (g34 x) (g14 x) = g169 x := by
  ext i
  fin_cases i <;> simp [g169, g34, g14, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v489, v490, v491, v492, v493, v495, v496, v497, v498, v499, v502, v503, v504, v505, v506, v509, v510, v511, v512, v513, v515, v516, v517, v518, v519, v522, v523, v524, v525, v526, v529, v530, v531, v532, v533, v535, v536, v537, v538, v539, v542, v543, v544, v545, v546, v2679, v2680, v2681, v2682, v2683, v2684, v2685, v2686, v2687, v2688, v2689, v2690, v2691, v2692, v2693, v93, v94] <;> ring

def g170 (x : Fin dimension → ℝ) : Space := ![v2698 x, v2703 x, v2708 x]

theorem g170_eq (x : Fin dimension → ℝ) : bwd (C x) (g169 x) = g170 x := by
  ext i
  fin_cases i <;> simp [g170, g169, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2694, v2695, v2696, v2697, v2698, v2699, v2700, v2701, v2702, v2703, v2704, v2705, v2706, v2707, v2708, v93, v94] <;> ring

def g171 (x : Fin dimension → ℝ) : Space := ![v2709 x, v2710 x, v2711 x]

theorem g171_eq (x : Fin dimension → ℝ) : -(g170 x) = g171 x := by
  ext i
  fin_cases i <;> simp [g171, g170, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2709, v2710, v2711, v93, v94] <;> ring

def g172 (x : Fin dimension → ℝ) : Space := ![v2716 x, v2721 x, v2726 x]

theorem g172_eq (x : Fin dimension → ℝ) : hess (C x) (g31 x) (g11 x) = g172 x := by
  ext i
  fin_cases i <;> simp [g172, g31, g11, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v567, v568, v569, v570, v571, v573, v574, v575, v576, v577, v580, v581, v582, v583, v584, v587, v588, v589, v590, v591, v593, v594, v595, v596, v597, v600, v601, v602, v603, v604, v607, v608, v609, v610, v611, v613, v614, v615, v616, v617, v620, v621, v622, v623, v624, v2712, v2713, v2714, v2715, v2716, v2717, v2718, v2719, v2720, v2721, v2722, v2723, v2724, v2725, v2726, v93, v94] <;> ring

def g173 (x : Fin dimension → ℝ) : Space := ![v2727 x, v2721 x, v2728 x]

theorem g173_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g172 x) = g173 x := by
  ext i
  fin_cases i <;> simp [g173, g172, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2727, v2728, v93, v94] <;> ring

def g174 (x : Fin dimension → ℝ) : Space := ![v2733 x, v2738 x, v2743 x]

theorem g174_eq (x : Fin dimension → ℝ) : bwd (C x) (g173 x) = g174 x := by
  ext i
  fin_cases i <;> simp [g174, g173, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2729, v2730, v2731, v2732, v2733, v2734, v2735, v2736, v2737, v2738, v2739, v2740, v2741, v2742, v2743, v93, v94] <;> ring

def g175 (x : Fin dimension → ℝ) : Space := ![v2744 x, v2745 x, v2746 x]

theorem g175_eq (x : Fin dimension → ℝ) : (g171 x) + (g174 x) = g175 x := by
  ext i
  fin_cases i <;> simp [g175, g171, g174, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2744, v2745, v2746, v93, v94] <;> ring

def g176 (x : Fin dimension → ℝ) : Space := ![v2747 x, v2748 x, v2746 x]

theorem g176_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g175 x) = g176 x := by
  ext i
  fin_cases i <;> simp [g176, g175, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2747, v2748, v93, v94] <;> ring

def g177 (x : Fin dimension → ℝ) : Space := ![v2768 x, v2788 x, v2808 x]

theorem g177_eq (x : Fin dimension → ℝ) : hess (C x) (g6 x) (g55 x) = g177 x := by
  ext i
  fin_cases i <;> simp [g177, g6, g55, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2749, v2750, v2751, v2752, v2753, v2754, v2755, v2756, v2757, v2758, v2759, v2760, v2761, v2762, v2763, v2764, v2765, v2766, v2767, v2768, v2769, v2770, v2771, v2772, v2773, v2774, v2775, v2776, v2777, v2778, v2779, v2780, v2781, v2782, v2783, v2784, v2785, v2786, v2787, v2788, v2789, v2790, v2791, v2792, v2793, v2794, v2795, v2796, v2797, v2798, v2799, v2800, v2801, v2802, v2803, v2804, v2805, v2806, v2807, v2808, v93, v94] <;> ring

def g178 (x : Fin dimension → ℝ) : Space := ![v2813 x, v2818 x, v2823 x]

theorem g178_eq (x : Fin dimension → ℝ) : bwd (C x) (g177 x) = g178 x := by
  ext i
  fin_cases i <;> simp [g178, g177, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2809, v2810, v2811, v2812, v2813, v2814, v2815, v2816, v2817, v2818, v2819, v2820, v2821, v2822, v2823, v93, v94] <;> ring

def g179 (x : Fin dimension → ℝ) : Space := ![v2824 x, v2825 x, v2826 x]

theorem g179_eq (x : Fin dimension → ℝ) : -(g178 x) = g179 x := by
  ext i
  fin_cases i <;> simp [g179, g178, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2824, v2825, v2826, v93, v94] <;> ring

def g180 (x : Fin dimension → ℝ) : Space := ![v2846 x, v2866 x, v2886 x]

theorem g180_eq (x : Fin dimension → ℝ) : hess (C x) (g3 x) (g52 x) = g180 x := by
  ext i
  fin_cases i <;> simp [g180, g3, g52, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2827, v2828, v2829, v2830, v2831, v2832, v2833, v2834, v2835, v2836, v2837, v2838, v2839, v2840, v2841, v2842, v2843, v2844, v2845, v2846, v2847, v2848, v2849, v2850, v2851, v2852, v2853, v2854, v2855, v2856, v2857, v2858, v2859, v2860, v2861, v2862, v2863, v2864, v2865, v2866, v2867, v2868, v2869, v2870, v2871, v2872, v2873, v2874, v2875, v2876, v2877, v2878, v2879, v2880, v2881, v2882, v2883, v2884, v2885, v2886, v93, v94] <;> ring

def g181 (x : Fin dimension → ℝ) : Space := ![v2887 x, v2866 x, v2888 x]

theorem g181_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g180 x) = g181 x := by
  ext i
  fin_cases i <;> simp [g181, g180, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2887, v2888, v93, v94] <;> ring

def g182 (x : Fin dimension → ℝ) : Space := ![v2893 x, v2898 x, v2903 x]

theorem g182_eq (x : Fin dimension → ℝ) : bwd (C x) (g181 x) = g182 x := by
  ext i
  fin_cases i <;> simp [g182, g181, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2889, v2890, v2891, v2892, v2893, v2894, v2895, v2896, v2897, v2898, v2899, v2900, v2901, v2902, v2903, v93, v94] <;> ring

def g183 (x : Fin dimension → ℝ) : Space := ![v2904 x, v2905 x, v2906 x]

theorem g183_eq (x : Fin dimension → ℝ) : (g179 x) + (g182 x) = g183 x := by
  ext i
  fin_cases i <;> simp [g183, g179, g182, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2904, v2905, v2906, v93, v94] <;> ring

def g184 (x : Fin dimension → ℝ) : Space := ![v2907 x, v2908 x, v2906 x]

theorem g184_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g183 x) = g184 x := by
  ext i
  fin_cases i <;> simp [g184, g183, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2907, v2908, v93, v94] <;> ring

def g185 (x : Fin dimension → ℝ) : Space := ![v2952 x, v2996 x, v3040 x]

theorem g185_eq (x : Fin dimension → ℝ) : cub (C x) (g2 x) (g2 x) (g10 x) = g185 x := by
  ext i
  fin_cases i <;> simp [g185, g2, g2, g10, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2501, v2507, v2514, v2523, v2530, v2542, v2551, v2557, v2564, v2573, v2580, v2592, v2601, v2607, v2614, v2623, v2630, v2642, v2909, v2910, v2911, v2912, v2913, v2914, v2915, v2916, v2917, v2918, v2919, v2920, v2921, v2922, v2923, v2924, v2925, v2926, v2927, v2928, v2929, v2930, v2931, v2932, v2933, v2934, v2935, v2936, v2937, v2938, v2939, v2940, v2941, v2942, v2943, v2944, v2945, v2946, v2947, v2948, v2949, v2950, v2951, v2952, v2953, v2954, v2955, v2956, v2957, v2958, v2959, v2960, v2961, v2962, v2963, v2964, v2965, v2966, v2967, v2968, v2969, v2970, v2971, v2972, v2973, v2974, v2975, v2976, v2977, v2978, v2979, v2980, v2981, v2982, v2983, v2984, v2985, v2986, v2987, v2988, v2989, v2990, v2991, v2992, v2993, v2994, v2995, v2996, v2997, v2998, v2999, v3000, v3001, v3002, v3003, v3004, v3005, v3006, v3007, v3008, v3009, v3010, v3011, v3012, v3013, v3014, v3015, v3016, v3017, v3018, v3019, v3020, v3021, v3022, v3023, v3024, v3025, v3026, v3027, v3028, v3029, v3030, v3031, v3032, v3033, v3034, v3035, v3036, v3037, v3038, v3039, v3040, v93, v94] <;> ring

def g186 (x : Fin dimension → ℝ) : Space := ![v3045 x, v3050 x, v3055 x]

theorem g186_eq (x : Fin dimension → ℝ) : hess (C x) (g26 x) (g10 x) = g186 x := by
  ext i
  fin_cases i <;> simp [g186, g26, g10, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v570, v576, v583, v590, v596, v603, v610, v616, v623, v649, v650, v651, v652, v654, v655, v656, v657, v660, v661, v662, v663, v666, v667, v668, v669, v671, v672, v673, v674, v677, v678, v679, v680, v683, v684, v685, v686, v688, v689, v690, v691, v694, v695, v696, v697, v3041, v3042, v3043, v3044, v3045, v3046, v3047, v3048, v3049, v3050, v3051, v3052, v3053, v3054, v3055, v93, v94] <;> ring

def g187 (x : Fin dimension → ℝ) : Space := ![v3075 x, v3095 x, v3115 x]

theorem g187_eq (x : Fin dimension → ℝ) : hess (C x) (g2 x) (g47 x) = g187 x := by
  ext i
  fin_cases i <;> simp [g187, g2, g47, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3056, v3057, v3058, v3059, v3060, v3061, v3062, v3063, v3064, v3065, v3066, v3067, v3068, v3069, v3070, v3071, v3072, v3073, v3074, v3075, v3076, v3077, v3078, v3079, v3080, v3081, v3082, v3083, v3084, v3085, v3086, v3087, v3088, v3089, v3090, v3091, v3092, v3093, v3094, v3095, v3096, v3097, v3098, v3099, v3100, v3101, v3102, v3103, v3104, v3105, v3106, v3107, v3108, v3109, v3110, v3111, v3112, v3113, v3114, v3115, v93, v94] <;> ring

def g188 (x : Fin dimension → ℝ) : Space := ![v3116 x, v3117 x, v3118 x]

theorem g188_eq (x : Fin dimension → ℝ) : (g185 x) + (g186 x) = g188 x := by
  ext i
  fin_cases i <;> simp [g188, g185, g186, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3116, v3117, v3118, v93, v94] <;> ring

def g189 (x : Fin dimension → ℝ) : Space := ![v3119 x, v3120 x, v3121 x]

theorem g189_eq (x : Fin dimension → ℝ) : (g188 x) + (g187 x) = g189 x := by
  ext i
  fin_cases i <;> simp [g189, g188, g187, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3119, v3120, v3121, v93, v94] <;> ring

def g190 (x : Fin dimension → ℝ) : Space := ![v3122 x, v3123 x, v3124 x]

theorem g190_eq (x : Fin dimension → ℝ) : (g189 x) + (g187 x) = g190 x := by
  ext i
  fin_cases i <;> simp [g190, g189, g187, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3122, v3123, v3124, v93, v94] <;> ring

def g191 (x : Fin dimension → ℝ) : Space := ![v3129 x, v3134 x, v3139 x]

theorem g191_eq (x : Fin dimension → ℝ) : bwd (C x) (g190 x) = g191 x := by
  ext i
  fin_cases i <;> simp [g191, g190, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3125, v3126, v3127, v3128, v3129, v3130, v3131, v3132, v3133, v3134, v3135, v3136, v3137, v3138, v3139, v93, v94] <;> ring

def g192 (x : Fin dimension → ℝ) : Space := ![v3140 x, v3141 x, v3142 x]

theorem g192_eq (x : Fin dimension → ℝ) : -(g191 x) = g192 x := by
  ext i
  fin_cases i <;> simp [g192, g191, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3140, v3141, v3142, v93, v94] <;> ring

def g193 (x : Fin dimension → ℝ) : Space := ![v3147 x, v3152 x, v3157 x]

theorem g193_eq (x : Fin dimension → ℝ) : hess (C x) (g29 x) (g10 x) = g193 x := by
  ext i
  fin_cases i <;> simp [g193, g29, g10, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v570, v576, v583, v590, v596, v603, v610, v616, v623, v649, v650, v651, v652, v654, v655, v656, v657, v660, v661, v662, v663, v666, v667, v668, v669, v671, v672, v673, v674, v677, v678, v679, v680, v683, v684, v685, v686, v688, v689, v690, v691, v694, v695, v696, v697, v3143, v3144, v3145, v3146, v3147, v3148, v3149, v3150, v3151, v3152, v3153, v3154, v3155, v3156, v3157, v93, v94] <;> ring

def g194 (x : Fin dimension → ℝ) : Space := ![v3162 x, v3167 x, v3172 x]

theorem g194_eq (x : Fin dimension → ℝ) : bwd (C x) (g193 x) = g194 x := by
  ext i
  fin_cases i <;> simp [g194, g193, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3158, v3159, v3160, v3161, v3162, v3163, v3164, v3165, v3166, v3167, v3168, v3169, v3170, v3171, v3172, v93, v94] <;> ring

def g195 (x : Fin dimension → ℝ) : Space := ![v3173 x, v3174 x, v3175 x]

theorem g195_eq (x : Fin dimension → ℝ) : -(g194 x) = g195 x := by
  ext i
  fin_cases i <;> simp [g195, g194, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3173, v3174, v3175, v93, v94] <;> ring

def g196 (x : Fin dimension → ℝ) : Space := ![v3195 x, v3215 x, v3235 x]

theorem g196_eq (x : Fin dimension → ℝ) : hess (C x) (g2 x) (g50 x) = g196 x := by
  ext i
  fin_cases i <;> simp [g196, g2, g50, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3176, v3177, v3178, v3179, v3180, v3181, v3182, v3183, v3184, v3185, v3186, v3187, v3188, v3189, v3190, v3191, v3192, v3193, v3194, v3195, v3196, v3197, v3198, v3199, v3200, v3201, v3202, v3203, v3204, v3205, v3206, v3207, v3208, v3209, v3210, v3211, v3212, v3213, v3214, v3215, v3216, v3217, v3218, v3219, v3220, v3221, v3222, v3223, v3224, v3225, v3226, v3227, v3228, v3229, v3230, v3231, v3232, v3233, v3234, v3235, v93, v94] <;> ring

def g197 (x : Fin dimension → ℝ) : Space := ![v3240 x, v3245 x, v3250 x]

theorem g197_eq (x : Fin dimension → ℝ) : bwd (C x) (g196 x) = g197 x := by
  ext i
  fin_cases i <;> simp [g197, g196, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3236, v3237, v3238, v3239, v3240, v3241, v3242, v3243, v3244, v3245, v3246, v3247, v3248, v3249, v3250, v93, v94] <;> ring

def g198 (x : Fin dimension → ℝ) : Space := ![v3251 x, v3252 x, v3253 x]

theorem g198_eq (x : Fin dimension → ℝ) : -(g197 x) = g198 x := by
  ext i
  fin_cases i <;> simp [g198, g197, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3251, v3252, v3253, v93, v94] <;> ring

def g199 (x : Fin dimension → ℝ) : Space := ![v84 x, v85 x, v86 x]

theorem g199_eq (x : Fin dimension → ℝ) : cub (C x) (axis1 x) (axis1 x) (axis2 x) = g199 x := by
  ext i
  fin_cases i <;> simp [g199, axis1, axis1, axis2, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v93, v94] <;> ring

def g200 (x : Fin dimension → ℝ) : Space := ![v3254 x, v85 x, v3255 x]

theorem g200_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g199 x) = g200 x := by
  ext i
  fin_cases i <;> simp [g200, g199, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3254, v3255, v93, v94] <;> ring

def g201 (x : Fin dimension → ℝ) : Space := ![v3260 x, v3265 x, v3270 x]

theorem g201_eq (x : Fin dimension → ℝ) : bwd (C x) (g200 x) = g201 x := by
  ext i
  fin_cases i <;> simp [g201, g200, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3256, v3257, v3258, v3259, v3260, v3261, v3262, v3263, v3264, v3265, v3266, v3267, v3268, v3269, v3270, v93, v94] <;> ring

def g202 (x : Fin dimension → ℝ) : Space := ![v3271 x, v3272 x, v3273 x]

theorem g202_eq (x : Fin dimension → ℝ) : (g192 x) + (g195 x) = g202 x := by
  ext i
  fin_cases i <;> simp [g202, g192, g195, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3271, v3272, v3273, v93, v94] <;> ring

def g203 (x : Fin dimension → ℝ) : Space := ![v3274 x, v3275 x, v3276 x]

theorem g203_eq (x : Fin dimension → ℝ) : (g202 x) + (g198 x) = g203 x := by
  ext i
  fin_cases i <;> simp [g203, g202, g198, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3274, v3275, v3276, v93, v94] <;> ring

def g204 (x : Fin dimension → ℝ) : Space := ![v3277 x, v3278 x, v3279 x]

theorem g204_eq (x : Fin dimension → ℝ) : (g203 x) + (g198 x) = g204 x := by
  ext i
  fin_cases i <;> simp [g204, g203, g198, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3277, v3278, v3279, v93, v94] <;> ring

def g205 (x : Fin dimension → ℝ) : Space := ![v3280 x, v3281 x, v3282 x]

theorem g205_eq (x : Fin dimension → ℝ) : (g204 x) + (g201 x) = g205 x := by
  ext i
  fin_cases i <;> simp [g205, g204, g201, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3280, v3281, v3282, v93, v94] <;> ring

def g206 (x : Fin dimension → ℝ) : Space := ![v3283 x, v3284 x, v3282 x]

theorem g206_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g205 x) = g206 x := by
  ext i
  fin_cases i <;> simp [g206, g205, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3283, v3284, v93, v94] <;> ring

def g207 (x : Fin dimension → ℝ) : Space := ![v3289 x, v3294 x, v3299 x]

theorem g207_eq (x : Fin dimension → ℝ) : fwd (C x) (g206 x) = g207 x := by
  ext i
  fin_cases i <;> simp [g207, g206, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3285, v3286, v3287, v3288, v3289, v3290, v3291, v3292, v3293, v3294, v3295, v3296, v3297, v3298, v3299, v93, v94] <;> ring

def g208 (x : Fin dimension → ℝ) : Space := ![v3300 x, v3294 x, v3301 x]

theorem g208_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g207 x) = g208 x := by
  ext i
  fin_cases i <;> simp [g208, g207, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3300, v3301, v93, v94] <;> ring

def g209 (x : Fin dimension → ℝ) : Space := ![v3306 x, v3311 x, v3316 x]

theorem g209_eq (x : Fin dimension → ℝ) : bwd (C x) (g208 x) = g209 x := by
  ext i
  fin_cases i <;> simp [g209, g208, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3302, v3303, v3304, v3305, v3306, v3307, v3308, v3309, v3310, v3311, v3312, v3313, v3314, v3315, v3316, v93, v94] <;> ring

def g210 (x : Fin dimension → ℝ) : Space := ![v3317 x, v3318 x, v3316 x]

theorem g210_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g209 x) = g210 x := by
  ext i
  fin_cases i <;> simp [g210, g209, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3317, v3318, v93, v94] <;> ring

def g211 (x : Fin dimension → ℝ) : Space := ![v3319 x, v3320 x, v3321 x]

theorem g211_eq (x : Fin dimension → ℝ) : (g168 x) + (g176 x) = g211 x := by
  ext i
  fin_cases i <;> simp [g211, g168, g176, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3319, v3320, v3321, v93, v94] <;> ring

def g212 (x : Fin dimension → ℝ) : Space := ![v3322 x, v3323 x, v3324 x]

theorem g212_eq (x : Fin dimension → ℝ) : (g211 x) + (g184 x) = g212 x := by
  ext i
  fin_cases i <;> simp [g212, g211, g184, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3322, v3323, v3324, v93, v94] <;> ring

def g213 (x : Fin dimension → ℝ) : Space := ![v3325 x, v3326 x, v3327 x]

theorem g213_eq (x : Fin dimension → ℝ) : (g212 x) + (g184 x) = g213 x := by
  ext i
  fin_cases i <;> simp [g213, g212, g184, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3325, v3326, v3327, v93, v94] <;> ring

def g214 (x : Fin dimension → ℝ) : Space := ![v3328 x, v3329 x, v3330 x]

theorem g214_eq (x : Fin dimension → ℝ) : (g213 x) + (g210 x) = g214 x := by
  ext i
  fin_cases i <;> simp [g214, g213, g210, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3328, v3329, v3330, v93, v94] <;> ring

def g215 (x : Fin dimension → ℝ) : Space := ![v3350 x, v3370 x, v3390 x]

theorem g215_eq (x : Fin dimension → ℝ) : cub (C x) (g6 x) (g14 x) (g14 x) = g215 x := by
  ext i
  fin_cases i <;> simp [g215, g6, g14, g14, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2135, v2136, v2137, v2138, v2139, v2141, v2142, v2143, v2144, v2145, v2148, v2149, v2150, v2151, v2152, v2157, v2158, v2159, v2160, v2161, v2164, v2165, v2166, v2167, v2168, v2176, v2177, v2178, v2179, v2180, v2185, v2186, v2187, v2188, v2189, v2191, v2192, v2193, v2194, v2195, v2198, v2199, v2200, v2201, v2202, v2207, v2208, v2209, v2210, v2211, v2214, v2215, v2216, v2217, v2218, v2226, v2227, v2228, v2229, v2230, v2235, v2236, v2237, v2238, v2239, v2241, v2242, v2243, v2244, v2245, v2248, v2249, v2250, v2251, v2252, v2257, v2258, v2259, v2260, v2261, v2264, v2265, v2266, v2267, v2268, v2276, v2277, v2278, v2279, v2280, v3331, v3332, v3333, v3334, v3335, v3336, v3337, v3338, v3339, v3340, v3341, v3342, v3343, v3344, v3345, v3346, v3347, v3348, v3349, v3350, v3351, v3352, v3353, v3354, v3355, v3356, v3357, v3358, v3359, v3360, v3361, v3362, v3363, v3364, v3365, v3366, v3367, v3368, v3369, v3370, v3371, v3372, v3373, v3374, v3375, v3376, v3377, v3378, v3379, v3380, v3381, v3382, v3383, v3384, v3385, v3386, v3387, v3388, v3389, v3390, v93, v94] <;> ring

def g216 (x : Fin dimension → ℝ) : Space := ![v3395 x, v3400 x, v3405 x]

theorem g216_eq (x : Fin dimension → ℝ) : hess (C x) (g39 x) (g14 x) = g216 x := by
  ext i
  fin_cases i <;> simp [g216, g39, g14, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v489, v490, v491, v492, v493, v495, v496, v497, v498, v499, v502, v503, v504, v505, v506, v509, v510, v511, v512, v513, v515, v516, v517, v518, v519, v522, v523, v524, v525, v526, v529, v530, v531, v532, v533, v535, v536, v537, v538, v539, v542, v543, v544, v545, v546, v3391, v3392, v3393, v3394, v3395, v3396, v3397, v3398, v3399, v3400, v3401, v3402, v3403, v3404, v3405, v93, v94] <;> ring

def g217 (x : Fin dimension → ℝ) : Space := ![v3410 x, v3415 x, v3420 x]

theorem g217_eq (x : Fin dimension → ℝ) : hess (C x) (g14 x) (g39 x) = g217 x := by
  ext i
  fin_cases i <;> simp [g217, g14, g39, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2300, v2301, v2302, v2303, v2304, v2306, v2307, v2308, v2309, v2310, v2313, v2314, v2315, v2316, v2317, v2320, v2321, v2322, v2323, v2324, v2326, v2327, v2328, v2329, v2330, v2333, v2334, v2335, v2336, v2337, v2340, v2341, v2342, v2343, v2344, v2346, v2347, v2348, v2349, v2350, v2353, v2354, v2355, v2356, v2357, v3406, v3407, v3408, v3409, v3410, v3411, v3412, v3413, v3414, v3415, v3416, v3417, v3418, v3419, v3420, v93, v94] <;> ring

def g218 (x : Fin dimension → ℝ) : Space := ![v3440 x, v3460 x, v3480 x]

theorem g218_eq (x : Fin dimension → ℝ) : hess (C x) (g6 x) (g60 x) = g218 x := by
  ext i
  fin_cases i <;> simp [g218, g6, g60, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3421, v3422, v3423, v3424, v3425, v3426, v3427, v3428, v3429, v3430, v3431, v3432, v3433, v3434, v3435, v3436, v3437, v3438, v3439, v3440, v3441, v3442, v3443, v3444, v3445, v3446, v3447, v3448, v3449, v3450, v3451, v3452, v3453, v3454, v3455, v3456, v3457, v3458, v3459, v3460, v3461, v3462, v3463, v3464, v3465, v3466, v3467, v3468, v3469, v3470, v3471, v3472, v3473, v3474, v3475, v3476, v3477, v3478, v3479, v3480, v93, v94] <;> ring

def g219 (x : Fin dimension → ℝ) : Space := ![v3481 x, v3482 x, v3483 x]

theorem g219_eq (x : Fin dimension → ℝ) : (g215 x) + (g216 x) = g219 x := by
  ext i
  fin_cases i <;> simp [g219, g215, g216, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3481, v3482, v3483, v93, v94] <;> ring

def g220 (x : Fin dimension → ℝ) : Space := ![v3484 x, v3485 x, v3486 x]

theorem g220_eq (x : Fin dimension → ℝ) : (g219 x) + (g217 x) = g220 x := by
  ext i
  fin_cases i <;> simp [g220, g219, g217, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3484, v3485, v3486, v93, v94] <;> ring

def g221 (x : Fin dimension → ℝ) : Space := ![v3487 x, v3488 x, v3489 x]

theorem g221_eq (x : Fin dimension → ℝ) : (g220 x) + (g218 x) = g221 x := by
  ext i
  fin_cases i <;> simp [g221, g220, g218, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3487, v3488, v3489, v93, v94] <;> ring

def g222 (x : Fin dimension → ℝ) : Space := ![v3494 x, v3499 x, v3504 x]

theorem g222_eq (x : Fin dimension → ℝ) : bwd (C x) (g221 x) = g222 x := by
  ext i
  fin_cases i <;> simp [g222, g221, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3490, v3491, v3492, v3493, v3494, v3495, v3496, v3497, v3498, v3499, v3500, v3501, v3502, v3503, v3504, v93, v94] <;> ring

def g223 (x : Fin dimension → ℝ) : Space := ![v3505 x, v3506 x, v3507 x]

theorem g223_eq (x : Fin dimension → ℝ) : -(g222 x) = g223 x := by
  ext i
  fin_cases i <;> simp [g223, g222, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3505, v3506, v3507, v93, v94] <;> ring

def g224 (x : Fin dimension → ℝ) : Space := ![v3512 x, v3517 x, v3522 x]

theorem g224_eq (x : Fin dimension → ℝ) : hess (C x) (g42 x) (g14 x) = g224 x := by
  ext i
  fin_cases i <;> simp [g224, g42, g14, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v489, v490, v491, v492, v493, v495, v496, v497, v498, v499, v502, v503, v504, v505, v506, v509, v510, v511, v512, v513, v515, v516, v517, v518, v519, v522, v523, v524, v525, v526, v529, v530, v531, v532, v533, v535, v536, v537, v538, v539, v542, v543, v544, v545, v546, v3508, v3509, v3510, v3511, v3512, v3513, v3514, v3515, v3516, v3517, v3518, v3519, v3520, v3521, v3522, v93, v94] <;> ring

def g225 (x : Fin dimension → ℝ) : Space := ![v3527 x, v3532 x, v3537 x]

theorem g225_eq (x : Fin dimension → ℝ) : bwd (C x) (g224 x) = g225 x := by
  ext i
  fin_cases i <;> simp [g225, g224, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3523, v3524, v3525, v3526, v3527, v3528, v3529, v3530, v3531, v3532, v3533, v3534, v3535, v3536, v3537, v93, v94] <;> ring

def g226 (x : Fin dimension → ℝ) : Space := ![v3538 x, v3539 x, v3540 x]

theorem g226_eq (x : Fin dimension → ℝ) : -(g225 x) = g226 x := by
  ext i
  fin_cases i <;> simp [g226, g225, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3538, v3539, v3540, v93, v94] <;> ring

def g227 (x : Fin dimension → ℝ) : Space := ![v3545 x, v3550 x, v3555 x]

theorem g227_eq (x : Fin dimension → ℝ) : hess (C x) (g14 x) (g42 x) = g227 x := by
  ext i
  fin_cases i <;> simp [g227, g14, g42, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2420, v2421, v2422, v2423, v2424, v2426, v2427, v2428, v2429, v2430, v2433, v2434, v2435, v2436, v2437, v2440, v2441, v2442, v2443, v2444, v2446, v2447, v2448, v2449, v2450, v2453, v2454, v2455, v2456, v2457, v2460, v2461, v2462, v2463, v2464, v2466, v2467, v2468, v2469, v2470, v2473, v2474, v2475, v2476, v2477, v3541, v3542, v3543, v3544, v3545, v3546, v3547, v3548, v3549, v3550, v3551, v3552, v3553, v3554, v3555, v93, v94] <;> ring

def g228 (x : Fin dimension → ℝ) : Space := ![v3560 x, v3565 x, v3570 x]

theorem g228_eq (x : Fin dimension → ℝ) : bwd (C x) (g227 x) = g228 x := by
  ext i
  fin_cases i <;> simp [g228, g227, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3556, v3557, v3558, v3559, v3560, v3561, v3562, v3563, v3564, v3565, v3566, v3567, v3568, v3569, v3570, v93, v94] <;> ring

def g229 (x : Fin dimension → ℝ) : Space := ![v3571 x, v3572 x, v3573 x]

theorem g229_eq (x : Fin dimension → ℝ) : -(g228 x) = g229 x := by
  ext i
  fin_cases i <;> simp [g229, g228, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3571, v3572, v3573, v93, v94] <;> ring

def g230 (x : Fin dimension → ℝ) : Space := ![v3593 x, v3613 x, v3633 x]

theorem g230_eq (x : Fin dimension → ℝ) : hess (C x) (g6 x) (g63 x) = g230 x := by
  ext i
  fin_cases i <;> simp [g230, g6, g63, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3574, v3575, v3576, v3577, v3578, v3579, v3580, v3581, v3582, v3583, v3584, v3585, v3586, v3587, v3588, v3589, v3590, v3591, v3592, v3593, v3594, v3595, v3596, v3597, v3598, v3599, v3600, v3601, v3602, v3603, v3604, v3605, v3606, v3607, v3608, v3609, v3610, v3611, v3612, v3613, v3614, v3615, v3616, v3617, v3618, v3619, v3620, v3621, v3622, v3623, v3624, v3625, v3626, v3627, v3628, v3629, v3630, v3631, v3632, v3633, v93, v94] <;> ring

def g231 (x : Fin dimension → ℝ) : Space := ![v3638 x, v3643 x, v3648 x]

theorem g231_eq (x : Fin dimension → ℝ) : bwd (C x) (g230 x) = g231 x := by
  ext i
  fin_cases i <;> simp [g231, g230, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3634, v3635, v3636, v3637, v3638, v3639, v3640, v3641, v3642, v3643, v3644, v3645, v3646, v3647, v3648, v93, v94] <;> ring

def g232 (x : Fin dimension → ℝ) : Space := ![v3649 x, v3650 x, v3651 x]

theorem g232_eq (x : Fin dimension → ℝ) : -(g231 x) = g232 x := by
  ext i
  fin_cases i <;> simp [g232, g231, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3649, v3650, v3651, v93, v94] <;> ring

def g233 (x : Fin dimension → ℝ) : Space := ![v3671 x, v3691 x, v3711 x]

theorem g233_eq (x : Fin dimension → ℝ) : cub (C x) (g3 x) (g11 x) (g11 x) = g233 x := by
  ext i
  fin_cases i <;> simp [g233, g3, g11, g11, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2498, v2499, v2500, v2501, v2502, v2504, v2505, v2506, v2507, v2508, v2511, v2512, v2513, v2514, v2515, v2520, v2521, v2522, v2523, v2524, v2527, v2528, v2529, v2530, v2531, v2539, v2540, v2541, v2542, v2543, v2548, v2549, v2550, v2551, v2552, v2554, v2555, v2556, v2557, v2558, v2561, v2562, v2563, v2564, v2565, v2570, v2571, v2572, v2573, v2574, v2577, v2578, v2579, v2580, v2581, v2589, v2590, v2591, v2592, v2593, v2598, v2599, v2600, v2601, v2602, v2604, v2605, v2606, v2607, v2608, v2611, v2612, v2613, v2614, v2615, v2620, v2621, v2622, v2623, v2624, v2627, v2628, v2629, v2630, v2631, v2639, v2640, v2641, v2642, v2643, v3652, v3653, v3654, v3655, v3656, v3657, v3658, v3659, v3660, v3661, v3662, v3663, v3664, v3665, v3666, v3667, v3668, v3669, v3670, v3671, v3672, v3673, v3674, v3675, v3676, v3677, v3678, v3679, v3680, v3681, v3682, v3683, v3684, v3685, v3686, v3687, v3688, v3689, v3690, v3691, v3692, v3693, v3694, v3695, v3696, v3697, v3698, v3699, v3700, v3701, v3702, v3703, v3704, v3705, v3706, v3707, v3708, v3709, v3710, v3711, v93, v94] <;> ring

def g234 (x : Fin dimension → ℝ) : Space := ![v3712 x, v3691 x, v3713 x]

theorem g234_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g233 x) = g234 x := by
  ext i
  fin_cases i <;> simp [g234, g233, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3712, v3713, v93, v94] <;> ring

def g235 (x : Fin dimension → ℝ) : Space := ![v3718 x, v3723 x, v3728 x]

theorem g235_eq (x : Fin dimension → ℝ) : bwd (C x) (g234 x) = g235 x := by
  ext i
  fin_cases i <;> simp [g235, g234, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3714, v3715, v3716, v3717, v3718, v3719, v3720, v3721, v3722, v3723, v3724, v3725, v3726, v3727, v3728, v93, v94] <;> ring

def g236 (x : Fin dimension → ℝ) : Space := ![v3729 x, v3730 x, v3731 x]

theorem g236_eq (x : Fin dimension → ℝ) : (g223 x) + (g226 x) = g236 x := by
  ext i
  fin_cases i <;> simp [g236, g223, g226, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3729, v3730, v3731, v93, v94] <;> ring

def g237 (x : Fin dimension → ℝ) : Space := ![v3732 x, v3733 x, v3734 x]

theorem g237_eq (x : Fin dimension → ℝ) : (g236 x) + (g229 x) = g237 x := by
  ext i
  fin_cases i <;> simp [g237, g236, g229, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3732, v3733, v3734, v93, v94] <;> ring

def g238 (x : Fin dimension → ℝ) : Space := ![v3735 x, v3736 x, v3737 x]

theorem g238_eq (x : Fin dimension → ℝ) : (g237 x) + (g232 x) = g238 x := by
  ext i
  fin_cases i <;> simp [g238, g237, g232, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3735, v3736, v3737, v93, v94] <;> ring

def g239 (x : Fin dimension → ℝ) : Space := ![v3738 x, v3739 x, v3740 x]

theorem g239_eq (x : Fin dimension → ℝ) : (g238 x) + (g235 x) = g239 x := by
  ext i
  fin_cases i <;> simp [g239, g238, g235, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3738, v3739, v3740, v93, v94] <;> ring

def g240 (x : Fin dimension → ℝ) : Space := ![v3741 x, v3742 x, v3740 x]

theorem g240_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g239 x) = g240 x := by
  ext i
  fin_cases i <;> simp [g240, g239, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3741, v3742, v93, v94] <;> ring

def g241 (x : Fin dimension → ℝ) : Space := ![v3747 x, v3752 x, v3757 x]

theorem g241_eq (x : Fin dimension → ℝ) : hess (C x) (g55 x) (g14 x) = g241 x := by
  ext i
  fin_cases i <;> simp [g241, g55, g14, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v489, v490, v491, v492, v493, v495, v496, v497, v498, v499, v502, v503, v504, v505, v506, v509, v510, v511, v512, v513, v515, v516, v517, v518, v519, v522, v523, v524, v525, v526, v529, v530, v531, v532, v533, v535, v536, v537, v538, v539, v542, v543, v544, v545, v546, v3743, v3744, v3745, v3746, v3747, v3748, v3749, v3750, v3751, v3752, v3753, v3754, v3755, v3756, v3757, v93, v94] <;> ring

def g242 (x : Fin dimension → ℝ) : Space := ![v3762 x, v3767 x, v3772 x]

theorem g242_eq (x : Fin dimension → ℝ) : bwd (C x) (g241 x) = g242 x := by
  ext i
  fin_cases i <;> simp [g242, g241, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3758, v3759, v3760, v3761, v3762, v3763, v3764, v3765, v3766, v3767, v3768, v3769, v3770, v3771, v3772, v93, v94] <;> ring

def g243 (x : Fin dimension → ℝ) : Space := ![v3773 x, v3774 x, v3775 x]

theorem g243_eq (x : Fin dimension → ℝ) : -(g242 x) = g243 x := by
  ext i
  fin_cases i <;> simp [g243, g242, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3773, v3774, v3775, v93, v94] <;> ring

def g244 (x : Fin dimension → ℝ) : Space := ![v3780 x, v3785 x, v3790 x]

theorem g244_eq (x : Fin dimension → ℝ) : hess (C x) (g52 x) (g11 x) = g244 x := by
  ext i
  fin_cases i <;> simp [g244, g52, g11, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v567, v568, v569, v570, v571, v573, v574, v575, v576, v577, v580, v581, v582, v583, v584, v587, v588, v589, v590, v591, v593, v594, v595, v596, v597, v600, v601, v602, v603, v604, v607, v608, v609, v610, v611, v613, v614, v615, v616, v617, v620, v621, v622, v623, v624, v3776, v3777, v3778, v3779, v3780, v3781, v3782, v3783, v3784, v3785, v3786, v3787, v3788, v3789, v3790, v93, v94] <;> ring

def g245 (x : Fin dimension → ℝ) : Space := ![v3791 x, v3785 x, v3792 x]

theorem g245_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g244 x) = g245 x := by
  ext i
  fin_cases i <;> simp [g245, g244, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3791, v3792, v93, v94] <;> ring

def g246 (x : Fin dimension → ℝ) : Space := ![v3797 x, v3802 x, v3807 x]

theorem g246_eq (x : Fin dimension → ℝ) : bwd (C x) (g245 x) = g246 x := by
  ext i
  fin_cases i <;> simp [g246, g245, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3793, v3794, v3795, v3796, v3797, v3798, v3799, v3800, v3801, v3802, v3803, v3804, v3805, v3806, v3807, v93, v94] <;> ring

def g247 (x : Fin dimension → ℝ) : Space := ![v3808 x, v3809 x, v3810 x]

theorem g247_eq (x : Fin dimension → ℝ) : (g243 x) + (g246 x) = g247 x := by
  ext i
  fin_cases i <;> simp [g247, g243, g246, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3808, v3809, v3810, v93, v94] <;> ring

def g248 (x : Fin dimension → ℝ) : Space := ![v3811 x, v3812 x, v3810 x]

theorem g248_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g247 x) = g248 x := by
  ext i
  fin_cases i <;> simp [g248, g247, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3811, v3812, v93, v94] <;> ring

def g249 (x : Fin dimension → ℝ) : Space := ![v3817 x, v3822 x, v3827 x]

theorem g249_eq (x : Fin dimension → ℝ) : hess (C x) (g14 x) (g55 x) = g249 x := by
  ext i
  fin_cases i <;> simp [g249, g14, g55, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2749, v2750, v2751, v2752, v2753, v2755, v2756, v2757, v2758, v2759, v2762, v2763, v2764, v2765, v2766, v2769, v2770, v2771, v2772, v2773, v2775, v2776, v2777, v2778, v2779, v2782, v2783, v2784, v2785, v2786, v2789, v2790, v2791, v2792, v2793, v2795, v2796, v2797, v2798, v2799, v2802, v2803, v2804, v2805, v2806, v3813, v3814, v3815, v3816, v3817, v3818, v3819, v3820, v3821, v3822, v3823, v3824, v3825, v3826, v3827, v93, v94] <;> ring

def g250 (x : Fin dimension → ℝ) : Space := ![v3832 x, v3837 x, v3842 x]

theorem g250_eq (x : Fin dimension → ℝ) : bwd (C x) (g249 x) = g250 x := by
  ext i
  fin_cases i <;> simp [g250, g249, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3828, v3829, v3830, v3831, v3832, v3833, v3834, v3835, v3836, v3837, v3838, v3839, v3840, v3841, v3842, v93, v94] <;> ring

def g251 (x : Fin dimension → ℝ) : Space := ![v3843 x, v3844 x, v3845 x]

theorem g251_eq (x : Fin dimension → ℝ) : -(g250 x) = g251 x := by
  ext i
  fin_cases i <;> simp [g251, g250, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3843, v3844, v3845, v93, v94] <;> ring

def g252 (x : Fin dimension → ℝ) : Space := ![v3850 x, v3855 x, v3860 x]

theorem g252_eq (x : Fin dimension → ℝ) : hess (C x) (g11 x) (g52 x) = g252 x := by
  ext i
  fin_cases i <;> simp [g252, g11, g52, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2827, v2828, v2829, v2830, v2831, v2833, v2834, v2835, v2836, v2837, v2840, v2841, v2842, v2843, v2844, v2847, v2848, v2849, v2850, v2851, v2853, v2854, v2855, v2856, v2857, v2860, v2861, v2862, v2863, v2864, v2867, v2868, v2869, v2870, v2871, v2873, v2874, v2875, v2876, v2877, v2880, v2881, v2882, v2883, v2884, v3846, v3847, v3848, v3849, v3850, v3851, v3852, v3853, v3854, v3855, v3856, v3857, v3858, v3859, v3860, v93, v94] <;> ring

def g253 (x : Fin dimension → ℝ) : Space := ![v3861 x, v3855 x, v3862 x]

theorem g253_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g252 x) = g253 x := by
  ext i
  fin_cases i <;> simp [g253, g252, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3861, v3862, v93, v94] <;> ring

def g254 (x : Fin dimension → ℝ) : Space := ![v3867 x, v3872 x, v3877 x]

theorem g254_eq (x : Fin dimension → ℝ) : bwd (C x) (g253 x) = g254 x := by
  ext i
  fin_cases i <;> simp [g254, g253, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3863, v3864, v3865, v3866, v3867, v3868, v3869, v3870, v3871, v3872, v3873, v3874, v3875, v3876, v3877, v93, v94] <;> ring

def g255 (x : Fin dimension → ℝ) : Space := ![v3878 x, v3879 x, v3880 x]

theorem g255_eq (x : Fin dimension → ℝ) : (g251 x) + (g254 x) = g255 x := by
  ext i
  fin_cases i <;> simp [g255, g251, g254, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3878, v3879, v3880, v93, v94] <;> ring

def g256 (x : Fin dimension → ℝ) : Space := ![v3881 x, v3882 x, v3880 x]

theorem g256_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g255 x) = g256 x := by
  ext i
  fin_cases i <;> simp [g256, g255, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3881, v3882, v93, v94] <;> ring

def g257 (x : Fin dimension → ℝ) : Space := ![v3902 x, v3922 x, v3942 x]

theorem g257_eq (x : Fin dimension → ℝ) : hess (C x) (g6 x) (g76 x) = g257 x := by
  ext i
  fin_cases i <;> simp [g257, g6, g76, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3883, v3884, v3885, v3886, v3887, v3888, v3889, v3890, v3891, v3892, v3893, v3894, v3895, v3896, v3897, v3898, v3899, v3900, v3901, v3902, v3903, v3904, v3905, v3906, v3907, v3908, v3909, v3910, v3911, v3912, v3913, v3914, v3915, v3916, v3917, v3918, v3919, v3920, v3921, v3922, v3923, v3924, v3925, v3926, v3927, v3928, v3929, v3930, v3931, v3932, v3933, v3934, v3935, v3936, v3937, v3938, v3939, v3940, v3941, v3942, v93, v94] <;> ring

def g258 (x : Fin dimension → ℝ) : Space := ![v3947 x, v3952 x, v3957 x]

theorem g258_eq (x : Fin dimension → ℝ) : bwd (C x) (g257 x) = g258 x := by
  ext i
  fin_cases i <;> simp [g258, g257, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3943, v3944, v3945, v3946, v3947, v3948, v3949, v3950, v3951, v3952, v3953, v3954, v3955, v3956, v3957, v93, v94] <;> ring

def g259 (x : Fin dimension → ℝ) : Space := ![v3958 x, v3959 x, v3960 x]

theorem g259_eq (x : Fin dimension → ℝ) : -(g258 x) = g259 x := by
  ext i
  fin_cases i <;> simp [g259, g258, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3958, v3959, v3960, v93, v94] <;> ring

def g260 (x : Fin dimension → ℝ) : Space := ![v3980 x, v4000 x, v4020 x]

theorem g260_eq (x : Fin dimension → ℝ) : hess (C x) (g3 x) (g73 x) = g260 x := by
  ext i
  fin_cases i <;> simp [g260, g3, g73, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3961, v3962, v3963, v3964, v3965, v3966, v3967, v3968, v3969, v3970, v3971, v3972, v3973, v3974, v3975, v3976, v3977, v3978, v3979, v3980, v3981, v3982, v3983, v3984, v3985, v3986, v3987, v3988, v3989, v3990, v3991, v3992, v3993, v3994, v3995, v3996, v3997, v3998, v3999, v4000, v4001, v4002, v4003, v4004, v4005, v4006, v4007, v4008, v4009, v4010, v4011, v4012, v4013, v4014, v4015, v4016, v4017, v4018, v4019, v4020, v93, v94] <;> ring

def g261 (x : Fin dimension → ℝ) : Space := ![v4021 x, v4000 x, v4022 x]

theorem g261_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g260 x) = g261 x := by
  ext i
  fin_cases i <;> simp [g261, g260, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4021, v4022, v93, v94] <;> ring

def g262 (x : Fin dimension → ℝ) : Space := ![v4027 x, v4032 x, v4037 x]

theorem g262_eq (x : Fin dimension → ℝ) : bwd (C x) (g261 x) = g262 x := by
  ext i
  fin_cases i <;> simp [g262, g261, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4023, v4024, v4025, v4026, v4027, v4028, v4029, v4030, v4031, v4032, v4033, v4034, v4035, v4036, v4037, v93, v94] <;> ring

def g263 (x : Fin dimension → ℝ) : Space := ![v4038 x, v4039 x, v4040 x]

theorem g263_eq (x : Fin dimension → ℝ) : (g259 x) + (g262 x) = g263 x := by
  ext i
  fin_cases i <;> simp [g263, g259, g262, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4038, v4039, v4040, v93, v94] <;> ring

def g264 (x : Fin dimension → ℝ) : Space := ![v4041 x, v4042 x, v4040 x]

theorem g264_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g263 x) = g264 x := by
  ext i
  fin_cases i <;> simp [g264, g263, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4041, v4042, v93, v94] <;> ring

def g265 (x : Fin dimension → ℝ) : Space := ![v4062 x, v4082 x, v4102 x]

theorem g265_eq (x : Fin dimension → ℝ) : cub (C x) (g2 x) (g10 x) (g10 x) = g265 x := by
  ext i
  fin_cases i <;> simp [g265, g2, g10, g10, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2501, v2507, v2514, v2523, v2530, v2542, v2551, v2557, v2564, v2573, v2580, v2592, v2601, v2607, v2614, v2623, v2630, v2642, v2909, v2910, v2911, v2912, v2914, v2915, v2916, v2917, v2920, v2921, v2922, v2923, v2928, v2929, v2930, v2931, v2934, v2935, v2936, v2937, v2945, v2946, v2947, v2948, v2953, v2954, v2955, v2956, v2958, v2959, v2960, v2961, v2964, v2965, v2966, v2967, v2972, v2973, v2974, v2975, v2978, v2979, v2980, v2981, v2989, v2990, v2991, v2992, v2997, v2998, v2999, v3000, v3002, v3003, v3004, v3005, v3008, v3009, v3010, v3011, v3016, v3017, v3018, v3019, v3022, v3023, v3024, v3025, v3033, v3034, v3035, v3036, v4043, v4044, v4045, v4046, v4047, v4048, v4049, v4050, v4051, v4052, v4053, v4054, v4055, v4056, v4057, v4058, v4059, v4060, v4061, v4062, v4063, v4064, v4065, v4066, v4067, v4068, v4069, v4070, v4071, v4072, v4073, v4074, v4075, v4076, v4077, v4078, v4079, v4080, v4081, v4082, v4083, v4084, v4085, v4086, v4087, v4088, v4089, v4090, v4091, v4092, v4093, v4094, v4095, v4096, v4097, v4098, v4099, v4100, v4101, v4102, v93, v94] <;> ring

def g266 (x : Fin dimension → ℝ) : Space := ![v4107 x, v4112 x, v4117 x]

theorem g266_eq (x : Fin dimension → ℝ) : hess (C x) (g47 x) (g10 x) = g266 x := by
  ext i
  fin_cases i <;> simp [g266, g47, g10, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v570, v576, v583, v590, v596, v603, v610, v616, v623, v649, v650, v651, v652, v654, v655, v656, v657, v660, v661, v662, v663, v666, v667, v668, v669, v671, v672, v673, v674, v677, v678, v679, v680, v683, v684, v685, v686, v688, v689, v690, v691, v694, v695, v696, v697, v4103, v4104, v4105, v4106, v4107, v4108, v4109, v4110, v4111, v4112, v4113, v4114, v4115, v4116, v4117, v93, v94] <;> ring

def g267 (x : Fin dimension → ℝ) : Space := ![v4122 x, v4127 x, v4132 x]

theorem g267_eq (x : Fin dimension → ℝ) : hess (C x) (g10 x) (g47 x) = g267 x := by
  ext i
  fin_cases i <;> simp [g267, g10, g47, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3056, v3057, v3058, v3059, v3060, v3062, v3063, v3064, v3065, v3066, v3069, v3070, v3071, v3072, v3073, v3076, v3077, v3078, v3079, v3080, v3082, v3083, v3084, v3085, v3086, v3089, v3090, v3091, v3092, v3093, v3096, v3097, v3098, v3099, v3100, v3102, v3103, v3104, v3105, v3106, v3109, v3110, v3111, v3112, v3113, v4118, v4119, v4120, v4121, v4122, v4123, v4124, v4125, v4126, v4127, v4128, v4129, v4130, v4131, v4132, v93, v94] <;> ring

def g268 (x : Fin dimension → ℝ) : Space := ![v4152 x, v4172 x, v4192 x]

theorem g268_eq (x : Fin dimension → ℝ) : hess (C x) (g2 x) (g68 x) = g268 x := by
  ext i
  fin_cases i <;> simp [g268, g2, g68, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4133, v4134, v4135, v4136, v4137, v4138, v4139, v4140, v4141, v4142, v4143, v4144, v4145, v4146, v4147, v4148, v4149, v4150, v4151, v4152, v4153, v4154, v4155, v4156, v4157, v4158, v4159, v4160, v4161, v4162, v4163, v4164, v4165, v4166, v4167, v4168, v4169, v4170, v4171, v4172, v4173, v4174, v4175, v4176, v4177, v4178, v4179, v4180, v4181, v4182, v4183, v4184, v4185, v4186, v4187, v4188, v4189, v4190, v4191, v4192, v93, v94] <;> ring

def g269 (x : Fin dimension → ℝ) : Space := ![v4193 x, v4194 x, v4195 x]

theorem g269_eq (x : Fin dimension → ℝ) : (g265 x) + (g266 x) = g269 x := by
  ext i
  fin_cases i <;> simp [g269, g265, g266, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4193, v4194, v4195, v93, v94] <;> ring

def g270 (x : Fin dimension → ℝ) : Space := ![v4196 x, v4197 x, v4198 x]

theorem g270_eq (x : Fin dimension → ℝ) : (g269 x) + (g267 x) = g270 x := by
  ext i
  fin_cases i <;> simp [g270, g269, g267, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4196, v4197, v4198, v93, v94] <;> ring

def g271 (x : Fin dimension → ℝ) : Space := ![v4199 x, v4200 x, v4201 x]

theorem g271_eq (x : Fin dimension → ℝ) : (g270 x) + (g268 x) = g271 x := by
  ext i
  fin_cases i <;> simp [g271, g270, g268, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4199, v4200, v4201, v93, v94] <;> ring

def g272 (x : Fin dimension → ℝ) : Space := ![v4206 x, v4211 x, v4216 x]

theorem g272_eq (x : Fin dimension → ℝ) : bwd (C x) (g271 x) = g272 x := by
  ext i
  fin_cases i <;> simp [g272, g271, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4202, v4203, v4204, v4205, v4206, v4207, v4208, v4209, v4210, v4211, v4212, v4213, v4214, v4215, v4216, v93, v94] <;> ring

def g273 (x : Fin dimension → ℝ) : Space := ![v4217 x, v4218 x, v4219 x]

theorem g273_eq (x : Fin dimension → ℝ) : -(g272 x) = g273 x := by
  ext i
  fin_cases i <;> simp [g273, g272, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4217, v4218, v4219, v93, v94] <;> ring

def g274 (x : Fin dimension → ℝ) : Space := ![v4224 x, v4229 x, v4234 x]

theorem g274_eq (x : Fin dimension → ℝ) : hess (C x) (g50 x) (g10 x) = g274 x := by
  ext i
  fin_cases i <;> simp [g274, g50, g10, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v570, v576, v583, v590, v596, v603, v610, v616, v623, v649, v650, v651, v652, v654, v655, v656, v657, v660, v661, v662, v663, v666, v667, v668, v669, v671, v672, v673, v674, v677, v678, v679, v680, v683, v684, v685, v686, v688, v689, v690, v691, v694, v695, v696, v697, v4220, v4221, v4222, v4223, v4224, v4225, v4226, v4227, v4228, v4229, v4230, v4231, v4232, v4233, v4234, v93, v94] <;> ring

def g275 (x : Fin dimension → ℝ) : Space := ![v4239 x, v4244 x, v4249 x]

theorem g275_eq (x : Fin dimension → ℝ) : bwd (C x) (g274 x) = g275 x := by
  ext i
  fin_cases i <;> simp [g275, g274, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4235, v4236, v4237, v4238, v4239, v4240, v4241, v4242, v4243, v4244, v4245, v4246, v4247, v4248, v4249, v93, v94] <;> ring

def g276 (x : Fin dimension → ℝ) : Space := ![v4250 x, v4251 x, v4252 x]

theorem g276_eq (x : Fin dimension → ℝ) : -(g275 x) = g276 x := by
  ext i
  fin_cases i <;> simp [g276, g275, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4250, v4251, v4252, v93, v94] <;> ring

def g277 (x : Fin dimension → ℝ) : Space := ![v4257 x, v4262 x, v4267 x]

theorem g277_eq (x : Fin dimension → ℝ) : hess (C x) (g10 x) (g50 x) = g277 x := by
  ext i
  fin_cases i <;> simp [g277, g10, g50, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3176, v3177, v3178, v3179, v3180, v3182, v3183, v3184, v3185, v3186, v3189, v3190, v3191, v3192, v3193, v3196, v3197, v3198, v3199, v3200, v3202, v3203, v3204, v3205, v3206, v3209, v3210, v3211, v3212, v3213, v3216, v3217, v3218, v3219, v3220, v3222, v3223, v3224, v3225, v3226, v3229, v3230, v3231, v3232, v3233, v4253, v4254, v4255, v4256, v4257, v4258, v4259, v4260, v4261, v4262, v4263, v4264, v4265, v4266, v4267, v93, v94] <;> ring

def g278 (x : Fin dimension → ℝ) : Space := ![v4272 x, v4277 x, v4282 x]

theorem g278_eq (x : Fin dimension → ℝ) : bwd (C x) (g277 x) = g278 x := by
  ext i
  fin_cases i <;> simp [g278, g277, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4268, v4269, v4270, v4271, v4272, v4273, v4274, v4275, v4276, v4277, v4278, v4279, v4280, v4281, v4282, v93, v94] <;> ring

def g279 (x : Fin dimension → ℝ) : Space := ![v4283 x, v4284 x, v4285 x]

theorem g279_eq (x : Fin dimension → ℝ) : -(g278 x) = g279 x := by
  ext i
  fin_cases i <;> simp [g279, g278, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4283, v4284, v4285, v93, v94] <;> ring

def g280 (x : Fin dimension → ℝ) : Space := ![v4305 x, v4325 x, v4345 x]

theorem g280_eq (x : Fin dimension → ℝ) : hess (C x) (g2 x) (g71 x) = g280 x := by
  ext i
  fin_cases i <;> simp [g280, g2, g71, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4286, v4287, v4288, v4289, v4290, v4291, v4292, v4293, v4294, v4295, v4296, v4297, v4298, v4299, v4300, v4301, v4302, v4303, v4304, v4305, v4306, v4307, v4308, v4309, v4310, v4311, v4312, v4313, v4314, v4315, v4316, v4317, v4318, v4319, v4320, v4321, v4322, v4323, v4324, v4325, v4326, v4327, v4328, v4329, v4330, v4331, v4332, v4333, v4334, v4335, v4336, v4337, v4338, v4339, v4340, v4341, v4342, v4343, v4344, v4345, v93, v94] <;> ring

def g281 (x : Fin dimension → ℝ) : Space := ![v4350 x, v4355 x, v4360 x]

theorem g281_eq (x : Fin dimension → ℝ) : bwd (C x) (g280 x) = g281 x := by
  ext i
  fin_cases i <;> simp [g281, g280, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4346, v4347, v4348, v4349, v4350, v4351, v4352, v4353, v4354, v4355, v4356, v4357, v4358, v4359, v4360, v93, v94] <;> ring

def g282 (x : Fin dimension → ℝ) : Space := ![v4361 x, v4362 x, v4363 x]

theorem g282_eq (x : Fin dimension → ℝ) : -(g281 x) = g282 x := by
  ext i
  fin_cases i <;> simp [g282, g281, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4361, v4362, v4363, v93, v94] <;> ring

def g283 (x : Fin dimension → ℝ) : Space := ![v87 x, v88 x, v89 x]

theorem g283_eq (x : Fin dimension → ℝ) : cub (C x) (axis1 x) (axis2 x) (axis2 x) = g283 x := by
  ext i
  fin_cases i <;> simp [g283, axis1, axis2, axis2, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v93, v94] <;> ring

def g284 (x : Fin dimension → ℝ) : Space := ![v4364 x, v88 x, v4365 x]

theorem g284_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g283 x) = g284 x := by
  ext i
  fin_cases i <;> simp [g284, g283, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4364, v4365, v93, v94] <;> ring

def g285 (x : Fin dimension → ℝ) : Space := ![v4370 x, v4375 x, v4380 x]

theorem g285_eq (x : Fin dimension → ℝ) : bwd (C x) (g284 x) = g285 x := by
  ext i
  fin_cases i <;> simp [g285, g284, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4366, v4367, v4368, v4369, v4370, v4371, v4372, v4373, v4374, v4375, v4376, v4377, v4378, v4379, v4380, v93, v94] <;> ring

def g286 (x : Fin dimension → ℝ) : Space := ![v4381 x, v4382 x, v4383 x]

theorem g286_eq (x : Fin dimension → ℝ) : (g273 x) + (g276 x) = g286 x := by
  ext i
  fin_cases i <;> simp [g286, g273, g276, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4381, v4382, v4383, v93, v94] <;> ring

def g287 (x : Fin dimension → ℝ) : Space := ![v4384 x, v4385 x, v4386 x]

theorem g287_eq (x : Fin dimension → ℝ) : (g286 x) + (g279 x) = g287 x := by
  ext i
  fin_cases i <;> simp [g287, g286, g279, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4384, v4385, v4386, v93, v94] <;> ring

def g288 (x : Fin dimension → ℝ) : Space := ![v4387 x, v4388 x, v4389 x]

theorem g288_eq (x : Fin dimension → ℝ) : (g287 x) + (g282 x) = g288 x := by
  ext i
  fin_cases i <;> simp [g288, g287, g282, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4387, v4388, v4389, v93, v94] <;> ring

def g289 (x : Fin dimension → ℝ) : Space := ![v4390 x, v4391 x, v4392 x]

theorem g289_eq (x : Fin dimension → ℝ) : (g288 x) + (g285 x) = g289 x := by
  ext i
  fin_cases i <;> simp [g289, g288, g285, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4390, v4391, v4392, v93, v94] <;> ring

def g290 (x : Fin dimension → ℝ) : Space := ![v4393 x, v4394 x, v4392 x]

theorem g290_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g289 x) = g290 x := by
  ext i
  fin_cases i <;> simp [g290, g289, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4393, v4394, v93, v94] <;> ring

def g291 (x : Fin dimension → ℝ) : Space := ![v4399 x, v4404 x, v4409 x]

theorem g291_eq (x : Fin dimension → ℝ) : fwd (C x) (g290 x) = g291 x := by
  ext i
  fin_cases i <;> simp [g291, g290, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4395, v4396, v4397, v4398, v4399, v4400, v4401, v4402, v4403, v4404, v4405, v4406, v4407, v4408, v4409, v93, v94] <;> ring

def g292 (x : Fin dimension → ℝ) : Space := ![v4410 x, v4404 x, v4411 x]

theorem g292_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g291 x) = g292 x := by
  ext i
  fin_cases i <;> simp [g292, g291, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4410, v4411, v93, v94] <;> ring

def g293 (x : Fin dimension → ℝ) : Space := ![v4416 x, v4421 x, v4426 x]

theorem g293_eq (x : Fin dimension → ℝ) : bwd (C x) (g292 x) = g293 x := by
  ext i
  fin_cases i <;> simp [g293, g292, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4412, v4413, v4414, v4415, v4416, v4417, v4418, v4419, v4420, v4421, v4422, v4423, v4424, v4425, v4426, v93, v94] <;> ring

def g294 (x : Fin dimension → ℝ) : Space := ![v4427 x, v4428 x, v4426 x]

theorem g294_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g293 x) = g294 x := by
  ext i
  fin_cases i <;> simp [g294, g293, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4427, v4428, v93, v94] <;> ring

def g295 (x : Fin dimension → ℝ) : Space := ![v4429 x, v4430 x, v4431 x]

theorem g295_eq (x : Fin dimension → ℝ) : (g240 x) + (g248 x) = g295 x := by
  ext i
  fin_cases i <;> simp [g295, g240, g248, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4429, v4430, v4431, v93, v94] <;> ring

def g296 (x : Fin dimension → ℝ) : Space := ![v4432 x, v4433 x, v4434 x]

theorem g296_eq (x : Fin dimension → ℝ) : (g295 x) + (g256 x) = g296 x := by
  ext i
  fin_cases i <;> simp [g296, g295, g256, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4432, v4433, v4434, v93, v94] <;> ring

def g297 (x : Fin dimension → ℝ) : Space := ![v4435 x, v4436 x, v4437 x]

theorem g297_eq (x : Fin dimension → ℝ) : (g296 x) + (g264 x) = g297 x := by
  ext i
  fin_cases i <;> simp [g297, g296, g264, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4435, v4436, v4437, v93, v94] <;> ring

def g298 (x : Fin dimension → ℝ) : Space := ![v4438 x, v4439 x, v4440 x]

theorem g298_eq (x : Fin dimension → ℝ) : (g297 x) + (g294 x) = g298 x := by
  ext i
  fin_cases i <;> simp [g298, g297, g294, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4438, v4439, v4440, v93, v94] <;> ring

def g299 (x : Fin dimension → ℝ) : Space := ![v4445 x, v4450 x, v4455 x]

theorem g299_eq (x : Fin dimension → ℝ) : cub (C x) (g14 x) (g14 x) (g14 x) = g299 x := by
  ext i
  fin_cases i <;> simp [g299, g14, g14, g14, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2135, v2136, v2137, v2138, v2139, v2141, v2142, v2143, v2144, v2145, v2148, v2149, v2150, v2151, v2152, v2157, v2158, v2159, v2160, v2161, v2164, v2165, v2166, v2167, v2168, v2176, v2177, v2178, v2179, v2180, v2185, v2186, v2187, v2188, v2189, v2191, v2192, v2193, v2194, v2195, v2198, v2199, v2200, v2201, v2202, v2207, v2208, v2209, v2210, v2211, v2214, v2215, v2216, v2217, v2218, v2226, v2227, v2228, v2229, v2230, v2235, v2236, v2237, v2238, v2239, v2241, v2242, v2243, v2244, v2245, v2248, v2249, v2250, v2251, v2252, v2257, v2258, v2259, v2260, v2261, v2264, v2265, v2266, v2267, v2268, v2276, v2277, v2278, v2279, v2280, v3331, v3332, v3333, v3334, v3335, v3337, v3338, v3339, v3340, v3341, v3344, v3345, v3346, v3347, v3348, v3351, v3352, v3353, v3354, v3355, v3357, v3358, v3359, v3360, v3361, v3364, v3365, v3366, v3367, v3368, v3371, v3372, v3373, v3374, v3375, v3377, v3378, v3379, v3380, v3381, v3384, v3385, v3386, v3387, v3388, v4441, v4442, v4443, v4444, v4445, v4446, v4447, v4448, v4449, v4450, v4451, v4452, v4453, v4454, v4455, v93, v94] <;> ring

def g300 (x : Fin dimension → ℝ) : Space := ![v4460 x, v4465 x, v4470 x]

theorem g300_eq (x : Fin dimension → ℝ) : hess (C x) (g60 x) (g14 x) = g300 x := by
  ext i
  fin_cases i <;> simp [g300, g60, g14, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v489, v490, v491, v492, v493, v495, v496, v497, v498, v499, v502, v503, v504, v505, v506, v509, v510, v511, v512, v513, v515, v516, v517, v518, v519, v522, v523, v524, v525, v526, v529, v530, v531, v532, v533, v535, v536, v537, v538, v539, v542, v543, v544, v545, v546, v4456, v4457, v4458, v4459, v4460, v4461, v4462, v4463, v4464, v4465, v4466, v4467, v4468, v4469, v4470, v93, v94] <;> ring

def g301 (x : Fin dimension → ℝ) : Space := ![v4475 x, v4480 x, v4485 x]

theorem g301_eq (x : Fin dimension → ℝ) : hess (C x) (g14 x) (g60 x) = g301 x := by
  ext i
  fin_cases i <;> simp [g301, g14, g60, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3421, v3422, v3423, v3424, v3425, v3427, v3428, v3429, v3430, v3431, v3434, v3435, v3436, v3437, v3438, v3441, v3442, v3443, v3444, v3445, v3447, v3448, v3449, v3450, v3451, v3454, v3455, v3456, v3457, v3458, v3461, v3462, v3463, v3464, v3465, v3467, v3468, v3469, v3470, v3471, v3474, v3475, v3476, v3477, v3478, v4471, v4472, v4473, v4474, v4475, v4476, v4477, v4478, v4479, v4480, v4481, v4482, v4483, v4484, v4485, v93, v94] <;> ring

def g302 (x : Fin dimension → ℝ) : Space := ![v4486 x, v4487 x, v4488 x]

theorem g302_eq (x : Fin dimension → ℝ) : (g299 x) + (g300 x) = g302 x := by
  ext i
  fin_cases i <;> simp [g302, g299, g300, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4486, v4487, v4488, v93, v94] <;> ring

def g303 (x : Fin dimension → ℝ) : Space := ![v4489 x, v4490 x, v4491 x]

theorem g303_eq (x : Fin dimension → ℝ) : (g302 x) + (g301 x) = g303 x := by
  ext i
  fin_cases i <;> simp [g303, g302, g301, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4489, v4490, v4491, v93, v94] <;> ring

def g304 (x : Fin dimension → ℝ) : Space := ![v4492 x, v4493 x, v4494 x]

theorem g304_eq (x : Fin dimension → ℝ) : (g303 x) + (g301 x) = g304 x := by
  ext i
  fin_cases i <;> simp [g304, g303, g301, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4492, v4493, v4494, v93, v94] <;> ring

def g305 (x : Fin dimension → ℝ) : Space := ![v4499 x, v4504 x, v4509 x]

theorem g305_eq (x : Fin dimension → ℝ) : bwd (C x) (g304 x) = g305 x := by
  ext i
  fin_cases i <;> simp [g305, g304, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4495, v4496, v4497, v4498, v4499, v4500, v4501, v4502, v4503, v4504, v4505, v4506, v4507, v4508, v4509, v93, v94] <;> ring

def g306 (x : Fin dimension → ℝ) : Space := ![v4510 x, v4511 x, v4512 x]

theorem g306_eq (x : Fin dimension → ℝ) : -(g305 x) = g306 x := by
  ext i
  fin_cases i <;> simp [g306, g305, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4510, v4511, v4512, v93, v94] <;> ring

def g307 (x : Fin dimension → ℝ) : Space := ![v4517 x, v4522 x, v4527 x]

theorem g307_eq (x : Fin dimension → ℝ) : hess (C x) (g63 x) (g14 x) = g307 x := by
  ext i
  fin_cases i <;> simp [g307, g63, g14, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v489, v490, v491, v492, v493, v495, v496, v497, v498, v499, v502, v503, v504, v505, v506, v509, v510, v511, v512, v513, v515, v516, v517, v518, v519, v522, v523, v524, v525, v526, v529, v530, v531, v532, v533, v535, v536, v537, v538, v539, v542, v543, v544, v545, v546, v4513, v4514, v4515, v4516, v4517, v4518, v4519, v4520, v4521, v4522, v4523, v4524, v4525, v4526, v4527, v93, v94] <;> ring

def g308 (x : Fin dimension → ℝ) : Space := ![v4532 x, v4537 x, v4542 x]

theorem g308_eq (x : Fin dimension → ℝ) : bwd (C x) (g307 x) = g308 x := by
  ext i
  fin_cases i <;> simp [g308, g307, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4528, v4529, v4530, v4531, v4532, v4533, v4534, v4535, v4536, v4537, v4538, v4539, v4540, v4541, v4542, v93, v94] <;> ring

def g309 (x : Fin dimension → ℝ) : Space := ![v4543 x, v4544 x, v4545 x]

theorem g309_eq (x : Fin dimension → ℝ) : -(g308 x) = g309 x := by
  ext i
  fin_cases i <;> simp [g309, g308, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4543, v4544, v4545, v93, v94] <;> ring

def g310 (x : Fin dimension → ℝ) : Space := ![v4550 x, v4555 x, v4560 x]

theorem g310_eq (x : Fin dimension → ℝ) : hess (C x) (g14 x) (g63 x) = g310 x := by
  ext i
  fin_cases i <;> simp [g310, g14, g63, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3574, v3575, v3576, v3577, v3578, v3580, v3581, v3582, v3583, v3584, v3587, v3588, v3589, v3590, v3591, v3594, v3595, v3596, v3597, v3598, v3600, v3601, v3602, v3603, v3604, v3607, v3608, v3609, v3610, v3611, v3614, v3615, v3616, v3617, v3618, v3620, v3621, v3622, v3623, v3624, v3627, v3628, v3629, v3630, v3631, v4546, v4547, v4548, v4549, v4550, v4551, v4552, v4553, v4554, v4555, v4556, v4557, v4558, v4559, v4560, v93, v94] <;> ring

def g311 (x : Fin dimension → ℝ) : Space := ![v4565 x, v4570 x, v4575 x]

theorem g311_eq (x : Fin dimension → ℝ) : bwd (C x) (g310 x) = g311 x := by
  ext i
  fin_cases i <;> simp [g311, g310, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4561, v4562, v4563, v4564, v4565, v4566, v4567, v4568, v4569, v4570, v4571, v4572, v4573, v4574, v4575, v93, v94] <;> ring

def g312 (x : Fin dimension → ℝ) : Space := ![v4576 x, v4577 x, v4578 x]

theorem g312_eq (x : Fin dimension → ℝ) : -(g311 x) = g312 x := by
  ext i
  fin_cases i <;> simp [g312, g311, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4576, v4577, v4578, v93, v94] <;> ring

def g313 (x : Fin dimension → ℝ) : Space := ![v4583 x, v4588 x, v4593 x]

theorem g313_eq (x : Fin dimension → ℝ) : cub (C x) (g11 x) (g11 x) (g11 x) = g313 x := by
  ext i
  fin_cases i <;> simp [g313, g11, g11, g11, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2498, v2499, v2500, v2501, v2502, v2504, v2505, v2506, v2507, v2508, v2511, v2512, v2513, v2514, v2515, v2520, v2521, v2522, v2523, v2524, v2527, v2528, v2529, v2530, v2531, v2539, v2540, v2541, v2542, v2543, v2548, v2549, v2550, v2551, v2552, v2554, v2555, v2556, v2557, v2558, v2561, v2562, v2563, v2564, v2565, v2570, v2571, v2572, v2573, v2574, v2577, v2578, v2579, v2580, v2581, v2589, v2590, v2591, v2592, v2593, v2598, v2599, v2600, v2601, v2602, v2604, v2605, v2606, v2607, v2608, v2611, v2612, v2613, v2614, v2615, v2620, v2621, v2622, v2623, v2624, v2627, v2628, v2629, v2630, v2631, v2639, v2640, v2641, v2642, v2643, v3652, v3653, v3654, v3655, v3656, v3658, v3659, v3660, v3661, v3662, v3665, v3666, v3667, v3668, v3669, v3672, v3673, v3674, v3675, v3676, v3678, v3679, v3680, v3681, v3682, v3685, v3686, v3687, v3688, v3689, v3692, v3693, v3694, v3695, v3696, v3698, v3699, v3700, v3701, v3702, v3705, v3706, v3707, v3708, v3709, v4579, v4580, v4581, v4582, v4583, v4584, v4585, v4586, v4587, v4588, v4589, v4590, v4591, v4592, v4593, v93, v94] <;> ring

def g314 (x : Fin dimension → ℝ) : Space := ![v4594 x, v4588 x, v4595 x]

theorem g314_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g313 x) = g314 x := by
  ext i
  fin_cases i <;> simp [g314, g313, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4594, v4595, v93, v94] <;> ring

def g315 (x : Fin dimension → ℝ) : Space := ![v4600 x, v4605 x, v4610 x]

theorem g315_eq (x : Fin dimension → ℝ) : bwd (C x) (g314 x) = g315 x := by
  ext i
  fin_cases i <;> simp [g315, g314, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4596, v4597, v4598, v4599, v4600, v4601, v4602, v4603, v4604, v4605, v4606, v4607, v4608, v4609, v4610, v93, v94] <;> ring

def g316 (x : Fin dimension → ℝ) : Space := ![v4611 x, v4612 x, v4613 x]

theorem g316_eq (x : Fin dimension → ℝ) : (g306 x) + (g309 x) = g316 x := by
  ext i
  fin_cases i <;> simp [g316, g306, g309, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4611, v4612, v4613, v93, v94] <;> ring

def g317 (x : Fin dimension → ℝ) : Space := ![v4614 x, v4615 x, v4616 x]

theorem g317_eq (x : Fin dimension → ℝ) : (g316 x) + (g312 x) = g317 x := by
  ext i
  fin_cases i <;> simp [g317, g316, g312, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4614, v4615, v4616, v93, v94] <;> ring

def g318 (x : Fin dimension → ℝ) : Space := ![v4617 x, v4618 x, v4619 x]

theorem g318_eq (x : Fin dimension → ℝ) : (g317 x) + (g312 x) = g318 x := by
  ext i
  fin_cases i <;> simp [g318, g317, g312, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4617, v4618, v4619, v93, v94] <;> ring

def g319 (x : Fin dimension → ℝ) : Space := ![v4620 x, v4621 x, v4622 x]

theorem g319_eq (x : Fin dimension → ℝ) : (g318 x) + (g315 x) = g319 x := by
  ext i
  fin_cases i <;> simp [g319, g318, g315, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4620, v4621, v4622, v93, v94] <;> ring

def g320 (x : Fin dimension → ℝ) : Space := ![v4623 x, v4624 x, v4622 x]

theorem g320_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g319 x) = g320 x := by
  ext i
  fin_cases i <;> simp [g320, g319, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4623, v4624, v93, v94] <;> ring

def g321 (x : Fin dimension → ℝ) : Space := ![v4629 x, v4634 x, v4639 x]

theorem g321_eq (x : Fin dimension → ℝ) : hess (C x) (g76 x) (g14 x) = g321 x := by
  ext i
  fin_cases i <;> simp [g321, g76, g14, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v489, v490, v491, v492, v493, v495, v496, v497, v498, v499, v502, v503, v504, v505, v506, v509, v510, v511, v512, v513, v515, v516, v517, v518, v519, v522, v523, v524, v525, v526, v529, v530, v531, v532, v533, v535, v536, v537, v538, v539, v542, v543, v544, v545, v546, v4625, v4626, v4627, v4628, v4629, v4630, v4631, v4632, v4633, v4634, v4635, v4636, v4637, v4638, v4639, v93, v94] <;> ring

def g322 (x : Fin dimension → ℝ) : Space := ![v4644 x, v4649 x, v4654 x]

theorem g322_eq (x : Fin dimension → ℝ) : bwd (C x) (g321 x) = g322 x := by
  ext i
  fin_cases i <;> simp [g322, g321, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4640, v4641, v4642, v4643, v4644, v4645, v4646, v4647, v4648, v4649, v4650, v4651, v4652, v4653, v4654, v93, v94] <;> ring

def g323 (x : Fin dimension → ℝ) : Space := ![v4655 x, v4656 x, v4657 x]

theorem g323_eq (x : Fin dimension → ℝ) : -(g322 x) = g323 x := by
  ext i
  fin_cases i <;> simp [g323, g322, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4655, v4656, v4657, v93, v94] <;> ring

def g324 (x : Fin dimension → ℝ) : Space := ![v4662 x, v4667 x, v4672 x]

theorem g324_eq (x : Fin dimension → ℝ) : hess (C x) (g73 x) (g11 x) = g324 x := by
  ext i
  fin_cases i <;> simp [g324, g73, g11, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v567, v568, v569, v570, v571, v573, v574, v575, v576, v577, v580, v581, v582, v583, v584, v587, v588, v589, v590, v591, v593, v594, v595, v596, v597, v600, v601, v602, v603, v604, v607, v608, v609, v610, v611, v613, v614, v615, v616, v617, v620, v621, v622, v623, v624, v4658, v4659, v4660, v4661, v4662, v4663, v4664, v4665, v4666, v4667, v4668, v4669, v4670, v4671, v4672, v93, v94] <;> ring

def g325 (x : Fin dimension → ℝ) : Space := ![v4673 x, v4667 x, v4674 x]

theorem g325_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g324 x) = g325 x := by
  ext i
  fin_cases i <;> simp [g325, g324, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4673, v4674, v93, v94] <;> ring

def g326 (x : Fin dimension → ℝ) : Space := ![v4679 x, v4684 x, v4689 x]

theorem g326_eq (x : Fin dimension → ℝ) : bwd (C x) (g325 x) = g326 x := by
  ext i
  fin_cases i <;> simp [g326, g325, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4675, v4676, v4677, v4678, v4679, v4680, v4681, v4682, v4683, v4684, v4685, v4686, v4687, v4688, v4689, v93, v94] <;> ring

def g327 (x : Fin dimension → ℝ) : Space := ![v4690 x, v4691 x, v4692 x]

theorem g327_eq (x : Fin dimension → ℝ) : (g323 x) + (g326 x) = g327 x := by
  ext i
  fin_cases i <;> simp [g327, g323, g326, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4690, v4691, v4692, v93, v94] <;> ring

def g328 (x : Fin dimension → ℝ) : Space := ![v4693 x, v4694 x, v4692 x]

theorem g328_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g327 x) = g328 x := by
  ext i
  fin_cases i <;> simp [g328, g327, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4693, v4694, v93, v94] <;> ring

def g329 (x : Fin dimension → ℝ) : Space := ![v4699 x, v4704 x, v4709 x]

theorem g329_eq (x : Fin dimension → ℝ) : hess (C x) (g14 x) (g76 x) = g329 x := by
  ext i
  fin_cases i <;> simp [g329, g14, g76, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3883, v3884, v3885, v3886, v3887, v3889, v3890, v3891, v3892, v3893, v3896, v3897, v3898, v3899, v3900, v3903, v3904, v3905, v3906, v3907, v3909, v3910, v3911, v3912, v3913, v3916, v3917, v3918, v3919, v3920, v3923, v3924, v3925, v3926, v3927, v3929, v3930, v3931, v3932, v3933, v3936, v3937, v3938, v3939, v3940, v4695, v4696, v4697, v4698, v4699, v4700, v4701, v4702, v4703, v4704, v4705, v4706, v4707, v4708, v4709, v93, v94] <;> ring

def g330 (x : Fin dimension → ℝ) : Space := ![v4714 x, v4719 x, v4724 x]

theorem g330_eq (x : Fin dimension → ℝ) : bwd (C x) (g329 x) = g330 x := by
  ext i
  fin_cases i <;> simp [g330, g329, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4710, v4711, v4712, v4713, v4714, v4715, v4716, v4717, v4718, v4719, v4720, v4721, v4722, v4723, v4724, v93, v94] <;> ring

def g331 (x : Fin dimension → ℝ) : Space := ![v4725 x, v4726 x, v4727 x]

theorem g331_eq (x : Fin dimension → ℝ) : -(g330 x) = g331 x := by
  ext i
  fin_cases i <;> simp [g331, g330, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4725, v4726, v4727, v93, v94] <;> ring

def g332 (x : Fin dimension → ℝ) : Space := ![v4732 x, v4737 x, v4742 x]

theorem g332_eq (x : Fin dimension → ℝ) : hess (C x) (g11 x) (g73 x) = g332 x := by
  ext i
  fin_cases i <;> simp [g332, g11, g73, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v3961, v3962, v3963, v3964, v3965, v3967, v3968, v3969, v3970, v3971, v3974, v3975, v3976, v3977, v3978, v3981, v3982, v3983, v3984, v3985, v3987, v3988, v3989, v3990, v3991, v3994, v3995, v3996, v3997, v3998, v4001, v4002, v4003, v4004, v4005, v4007, v4008, v4009, v4010, v4011, v4014, v4015, v4016, v4017, v4018, v4728, v4729, v4730, v4731, v4732, v4733, v4734, v4735, v4736, v4737, v4738, v4739, v4740, v4741, v4742, v93, v94] <;> ring

def g333 (x : Fin dimension → ℝ) : Space := ![v4743 x, v4737 x, v4744 x]

theorem g333_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g332 x) = g333 x := by
  ext i
  fin_cases i <;> simp [g333, g332, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4743, v4744, v93, v94] <;> ring

def g334 (x : Fin dimension → ℝ) : Space := ![v4749 x, v4754 x, v4759 x]

theorem g334_eq (x : Fin dimension → ℝ) : bwd (C x) (g333 x) = g334 x := by
  ext i
  fin_cases i <;> simp [g334, g333, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4745, v4746, v4747, v4748, v4749, v4750, v4751, v4752, v4753, v4754, v4755, v4756, v4757, v4758, v4759, v93, v94] <;> ring

def g335 (x : Fin dimension → ℝ) : Space := ![v4760 x, v4761 x, v4762 x]

theorem g335_eq (x : Fin dimension → ℝ) : (g331 x) + (g334 x) = g335 x := by
  ext i
  fin_cases i <;> simp [g335, g331, g334, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4760, v4761, v4762, v93, v94] <;> ring

def g336 (x : Fin dimension → ℝ) : Space := ![v4763 x, v4764 x, v4762 x]

theorem g336_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g335 x) = g336 x := by
  ext i
  fin_cases i <;> simp [g336, g335, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4763, v4764, v93, v94] <;> ring

def g337 (x : Fin dimension → ℝ) : Space := ![v4769 x, v4774 x, v4779 x]

theorem g337_eq (x : Fin dimension → ℝ) : cub (C x) (g10 x) (g10 x) (g10 x) = g337 x := by
  ext i
  fin_cases i <;> simp [g337, g10, g10, g10, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v2501, v2507, v2514, v2523, v2530, v2542, v2551, v2557, v2564, v2573, v2580, v2592, v2601, v2607, v2614, v2623, v2630, v2642, v2909, v2910, v2911, v2912, v2914, v2915, v2916, v2917, v2920, v2921, v2922, v2923, v2928, v2929, v2930, v2931, v2934, v2935, v2936, v2937, v2945, v2946, v2947, v2948, v2953, v2954, v2955, v2956, v2958, v2959, v2960, v2961, v2964, v2965, v2966, v2967, v2972, v2973, v2974, v2975, v2978, v2979, v2980, v2981, v2989, v2990, v2991, v2992, v2997, v2998, v2999, v3000, v3002, v3003, v3004, v3005, v3008, v3009, v3010, v3011, v3016, v3017, v3018, v3019, v3022, v3023, v3024, v3025, v3033, v3034, v3035, v3036, v4043, v4044, v4045, v4046, v4047, v4049, v4050, v4051, v4052, v4053, v4056, v4057, v4058, v4059, v4060, v4063, v4064, v4065, v4066, v4067, v4069, v4070, v4071, v4072, v4073, v4076, v4077, v4078, v4079, v4080, v4083, v4084, v4085, v4086, v4087, v4089, v4090, v4091, v4092, v4093, v4096, v4097, v4098, v4099, v4100, v4765, v4766, v4767, v4768, v4769, v4770, v4771, v4772, v4773, v4774, v4775, v4776, v4777, v4778, v4779, v93, v94] <;> ring

def g338 (x : Fin dimension → ℝ) : Space := ![v4784 x, v4789 x, v4794 x]

theorem g338_eq (x : Fin dimension → ℝ) : hess (C x) (g68 x) (g10 x) = g338 x := by
  ext i
  fin_cases i <;> simp [g338, g68, g10, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v570, v576, v583, v590, v596, v603, v610, v616, v623, v649, v650, v651, v652, v654, v655, v656, v657, v660, v661, v662, v663, v666, v667, v668, v669, v671, v672, v673, v674, v677, v678, v679, v680, v683, v684, v685, v686, v688, v689, v690, v691, v694, v695, v696, v697, v4780, v4781, v4782, v4783, v4784, v4785, v4786, v4787, v4788, v4789, v4790, v4791, v4792, v4793, v4794, v93, v94] <;> ring

def g339 (x : Fin dimension → ℝ) : Space := ![v4799 x, v4804 x, v4809 x]

theorem g339_eq (x : Fin dimension → ℝ) : hess (C x) (g10 x) (g68 x) = g339 x := by
  ext i
  fin_cases i <;> simp [g339, g10, g68, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4133, v4134, v4135, v4136, v4137, v4139, v4140, v4141, v4142, v4143, v4146, v4147, v4148, v4149, v4150, v4153, v4154, v4155, v4156, v4157, v4159, v4160, v4161, v4162, v4163, v4166, v4167, v4168, v4169, v4170, v4173, v4174, v4175, v4176, v4177, v4179, v4180, v4181, v4182, v4183, v4186, v4187, v4188, v4189, v4190, v4795, v4796, v4797, v4798, v4799, v4800, v4801, v4802, v4803, v4804, v4805, v4806, v4807, v4808, v4809, v93, v94] <;> ring

def g340 (x : Fin dimension → ℝ) : Space := ![v4810 x, v4811 x, v4812 x]

theorem g340_eq (x : Fin dimension → ℝ) : (g337 x) + (g338 x) = g340 x := by
  ext i
  fin_cases i <;> simp [g340, g337, g338, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4810, v4811, v4812, v93, v94] <;> ring

def g341 (x : Fin dimension → ℝ) : Space := ![v4813 x, v4814 x, v4815 x]

theorem g341_eq (x : Fin dimension → ℝ) : (g340 x) + (g339 x) = g341 x := by
  ext i
  fin_cases i <;> simp [g341, g340, g339, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4813, v4814, v4815, v93, v94] <;> ring

def g342 (x : Fin dimension → ℝ) : Space := ![v4816 x, v4817 x, v4818 x]

theorem g342_eq (x : Fin dimension → ℝ) : (g341 x) + (g339 x) = g342 x := by
  ext i
  fin_cases i <;> simp [g342, g341, g339, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4816, v4817, v4818, v93, v94] <;> ring

def g343 (x : Fin dimension → ℝ) : Space := ![v4823 x, v4828 x, v4833 x]

theorem g343_eq (x : Fin dimension → ℝ) : bwd (C x) (g342 x) = g343 x := by
  ext i
  fin_cases i <;> simp [g343, g342, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4819, v4820, v4821, v4822, v4823, v4824, v4825, v4826, v4827, v4828, v4829, v4830, v4831, v4832, v4833, v93, v94] <;> ring

def g344 (x : Fin dimension → ℝ) : Space := ![v4834 x, v4835 x, v4836 x]

theorem g344_eq (x : Fin dimension → ℝ) : -(g343 x) = g344 x := by
  ext i
  fin_cases i <;> simp [g344, g343, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4834, v4835, v4836, v93, v94] <;> ring

def g345 (x : Fin dimension → ℝ) : Space := ![v4841 x, v4846 x, v4851 x]

theorem g345_eq (x : Fin dimension → ℝ) : hess (C x) (g71 x) (g10 x) = g345 x := by
  ext i
  fin_cases i <;> simp [g345, g71, g10, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v570, v576, v583, v590, v596, v603, v610, v616, v623, v649, v650, v651, v652, v654, v655, v656, v657, v660, v661, v662, v663, v666, v667, v668, v669, v671, v672, v673, v674, v677, v678, v679, v680, v683, v684, v685, v686, v688, v689, v690, v691, v694, v695, v696, v697, v4837, v4838, v4839, v4840, v4841, v4842, v4843, v4844, v4845, v4846, v4847, v4848, v4849, v4850, v4851, v93, v94] <;> ring

def g346 (x : Fin dimension → ℝ) : Space := ![v4856 x, v4861 x, v4866 x]

theorem g346_eq (x : Fin dimension → ℝ) : bwd (C x) (g345 x) = g346 x := by
  ext i
  fin_cases i <;> simp [g346, g345, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4852, v4853, v4854, v4855, v4856, v4857, v4858, v4859, v4860, v4861, v4862, v4863, v4864, v4865, v4866, v93, v94] <;> ring

def g347 (x : Fin dimension → ℝ) : Space := ![v4867 x, v4868 x, v4869 x]

theorem g347_eq (x : Fin dimension → ℝ) : -(g346 x) = g347 x := by
  ext i
  fin_cases i <;> simp [g347, g346, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4867, v4868, v4869, v93, v94] <;> ring

def g348 (x : Fin dimension → ℝ) : Space := ![v4874 x, v4879 x, v4884 x]

theorem g348_eq (x : Fin dimension → ℝ) : hess (C x) (g10 x) (g71 x) = g348 x := by
  ext i
  fin_cases i <;> simp [g348, g10, g71, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4286, v4287, v4288, v4289, v4290, v4292, v4293, v4294, v4295, v4296, v4299, v4300, v4301, v4302, v4303, v4306, v4307, v4308, v4309, v4310, v4312, v4313, v4314, v4315, v4316, v4319, v4320, v4321, v4322, v4323, v4326, v4327, v4328, v4329, v4330, v4332, v4333, v4334, v4335, v4336, v4339, v4340, v4341, v4342, v4343, v4870, v4871, v4872, v4873, v4874, v4875, v4876, v4877, v4878, v4879, v4880, v4881, v4882, v4883, v4884, v93, v94] <;> ring

def g349 (x : Fin dimension → ℝ) : Space := ![v4889 x, v4894 x, v4899 x]

theorem g349_eq (x : Fin dimension → ℝ) : bwd (C x) (g348 x) = g349 x := by
  ext i
  fin_cases i <;> simp [g349, g348, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4885, v4886, v4887, v4888, v4889, v4890, v4891, v4892, v4893, v4894, v4895, v4896, v4897, v4898, v4899, v93, v94] <;> ring

def g350 (x : Fin dimension → ℝ) : Space := ![v4900 x, v4901 x, v4902 x]

theorem g350_eq (x : Fin dimension → ℝ) : -(g349 x) = g350 x := by
  ext i
  fin_cases i <;> simp [g350, g349, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4900, v4901, v4902, v93, v94] <;> ring

def g351 (x : Fin dimension → ℝ) : Space := ![v90 x, v91 x, v92 x]

theorem g351_eq (x : Fin dimension → ℝ) : cub (C x) (axis2 x) (axis2 x) (axis2 x) = g351 x := by
  ext i
  fin_cases i <;> simp [g351, axis2, axis2, axis2, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v93, v94] <;> ring

def g352 (x : Fin dimension → ℝ) : Space := ![v4903 x, v91 x, v4904 x]

theorem g352_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g351 x) = g352 x := by
  ext i
  fin_cases i <;> simp [g352, g351, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4903, v4904, v93, v94] <;> ring

def g353 (x : Fin dimension → ℝ) : Space := ![v4909 x, v4914 x, v4919 x]

theorem g353_eq (x : Fin dimension → ℝ) : bwd (C x) (g352 x) = g353 x := by
  ext i
  fin_cases i <;> simp [g353, g352, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4905, v4906, v4907, v4908, v4909, v4910, v4911, v4912, v4913, v4914, v4915, v4916, v4917, v4918, v4919, v93, v94] <;> ring

def g354 (x : Fin dimension → ℝ) : Space := ![v4920 x, v4921 x, v4922 x]

theorem g354_eq (x : Fin dimension → ℝ) : (g344 x) + (g347 x) = g354 x := by
  ext i
  fin_cases i <;> simp [g354, g344, g347, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4920, v4921, v4922, v93, v94] <;> ring

def g355 (x : Fin dimension → ℝ) : Space := ![v4923 x, v4924 x, v4925 x]

theorem g355_eq (x : Fin dimension → ℝ) : (g354 x) + (g350 x) = g355 x := by
  ext i
  fin_cases i <;> simp [g355, g354, g350, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4923, v4924, v4925, v93, v94] <;> ring

def g356 (x : Fin dimension → ℝ) : Space := ![v4926 x, v4927 x, v4928 x]

theorem g356_eq (x : Fin dimension → ℝ) : (g355 x) + (g350 x) = g356 x := by
  ext i
  fin_cases i <;> simp [g356, g355, g350, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4926, v4927, v4928, v93, v94] <;> ring

def g357 (x : Fin dimension → ℝ) : Space := ![v4929 x, v4930 x, v4931 x]

theorem g357_eq (x : Fin dimension → ℝ) : (g356 x) + (g353 x) = g357 x := by
  ext i
  fin_cases i <;> simp [g357, g356, g353, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4929, v4930, v4931, v93, v94] <;> ring

def g358 (x : Fin dimension → ℝ) : Space := ![v4932 x, v4933 x, v4931 x]

theorem g358_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g357 x) = g358 x := by
  ext i
  fin_cases i <;> simp [g358, g357, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4932, v4933, v93, v94] <;> ring

def g359 (x : Fin dimension → ℝ) : Space := ![v4938 x, v4943 x, v4948 x]

theorem g359_eq (x : Fin dimension → ℝ) : fwd (C x) (g358 x) = g359 x := by
  ext i
  fin_cases i <;> simp [g359, g358, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4934, v4935, v4936, v4937, v4938, v4939, v4940, v4941, v4942, v4943, v4944, v4945, v4946, v4947, v4948, v93, v94] <;> ring

def g360 (x : Fin dimension → ℝ) : Space := ![v4949 x, v4943 x, v4950 x]

theorem g360_eq (x : Fin dimension → ℝ) : quarterReversorLinear true (g359 x) = g360 x := by
  ext i
  fin_cases i <;> simp [g360, g359, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4949, v4950, v93, v94] <;> ring

def g361 (x : Fin dimension → ℝ) : Space := ![v4955 x, v4960 x, v4965 x]

theorem g361_eq (x : Fin dimension → ℝ) : bwd (C x) (g360 x) = g361 x := by
  ext i
  fin_cases i <;> simp [g361, g360, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4951, v4952, v4953, v4954, v4955, v4956, v4957, v4958, v4959, v4960, v4961, v4962, v4963, v4964, v4965, v93, v94] <;> ring

def g362 (x : Fin dimension → ℝ) : Space := ![v4966 x, v4967 x, v4965 x]

theorem g362_eq (x : Fin dimension → ℝ) : quarterReversorLinear false (g361 x) = g362 x := by
  ext i
  fin_cases i <;> simp [g362, g361, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4966, v4967, v93, v94] <;> ring

def g363 (x : Fin dimension → ℝ) : Space := ![v4968 x, v4969 x, v4970 x]

theorem g363_eq (x : Fin dimension → ℝ) : (g320 x) + (g328 x) = g363 x := by
  ext i
  fin_cases i <;> simp [g363, g320, g328, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4968, v4969, v4970, v93, v94] <;> ring

def g364 (x : Fin dimension → ℝ) : Space := ![v4971 x, v4972 x, v4973 x]

theorem g364_eq (x : Fin dimension → ℝ) : (g363 x) + (g336 x) = g364 x := by
  ext i
  fin_cases i <;> simp [g364, g363, g336, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4971, v4972, v4973, v93, v94] <;> ring

def g365 (x : Fin dimension → ℝ) : Space := ![v4974 x, v4975 x, v4976 x]

theorem g365_eq (x : Fin dimension → ℝ) : (g364 x) + (g336 x) = g365 x := by
  ext i
  fin_cases i <;> simp [g365, g364, g336, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4974, v4975, v4976, v93, v94] <;> ring

def g366 (x : Fin dimension → ℝ) : Space := ![v4977 x, v4978 x, v4979 x]

theorem g366_eq (x : Fin dimension → ℝ) : (g365 x) + (g362 x) = g366 x := by
  ext i
  fin_cases i <;> simp [g366, g365, g362, C, fwd, bwd, hess, cub, linear, quadratic, trilinear, quarterReversorLinear_apply, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.neg_apply, v4977, v4978, v4979, v93, v94] <;> ring

theorem source1_0_eq (x : Fin dimension → ℝ) : fa (C x) (axis1 x) = g7 x := by
  simp only [fa,fh,fk,qa,qh,qk,invH,invK,g0_eq, g1_eq, g2_eq, g3_eq, g4_eq, g5_eq, g6_eq, g7_eq, g8_eq, g9_eq, g10_eq, g11_eq, g12_eq, g13_eq, g14_eq, g15_eq, g16_eq, g17_eq, g18_eq, g19_eq, g20_eq, g21_eq, g22_eq, g23_eq, g24_eq, g25_eq, g26_eq, g27_eq, g28_eq, g29_eq, g30_eq, g31_eq, g32_eq, g33_eq, g34_eq, g35_eq, g36_eq, g37_eq, g38_eq, g39_eq, g40_eq, g41_eq, g42_eq, g43_eq, g44_eq, g45_eq, g46_eq, g47_eq, g48_eq, g49_eq, g50_eq, g51_eq, g52_eq, g53_eq, g54_eq, g55_eq, g56_eq, g57_eq, g58_eq, g59_eq, g60_eq, g61_eq, g62_eq, g63_eq, g64_eq, g65_eq, g66_eq, g67_eq, g68_eq, g69_eq, g70_eq, g71_eq, g72_eq, g73_eq, g74_eq, g75_eq, g76_eq, g77_eq, g78_eq, g79_eq, g80_eq, g81_eq, g82_eq, g83_eq, g84_eq, g85_eq, g86_eq, g87_eq, g88_eq, g89_eq, g90_eq, g91_eq, g92_eq, g93_eq, g94_eq, g95_eq, g96_eq, g97_eq, g98_eq, g99_eq, g100_eq, g101_eq, g102_eq, g103_eq, g104_eq, g105_eq, g106_eq, g107_eq, g108_eq, g109_eq, g110_eq, g111_eq, g112_eq, g113_eq, g114_eq, g115_eq, g116_eq, g117_eq, g118_eq, g119_eq, g120_eq, g121_eq, g122_eq, g123_eq, g124_eq, g125_eq, g126_eq, g127_eq, g128_eq, g129_eq, g130_eq, g131_eq, g132_eq, g133_eq, g134_eq, g135_eq, g136_eq, g137_eq, g138_eq, g139_eq, g140_eq, g141_eq, g142_eq, g143_eq, g144_eq, g145_eq, g146_eq, g147_eq, g148_eq, g149_eq, g150_eq, g151_eq, g152_eq, g153_eq, g154_eq, g155_eq, g156_eq, g157_eq, g158_eq, g159_eq, g160_eq, g161_eq, g162_eq, g163_eq, g164_eq, g165_eq, g166_eq, g167_eq, g168_eq, g169_eq, g170_eq, g171_eq, g172_eq, g173_eq, g174_eq, g175_eq, g176_eq, g177_eq, g178_eq, g179_eq, g180_eq, g181_eq, g182_eq, g183_eq, g184_eq, g185_eq, g186_eq, g187_eq, g188_eq, g189_eq, g190_eq, g191_eq, g192_eq, g193_eq, g194_eq, g195_eq, g196_eq, g197_eq, g198_eq, g199_eq, g200_eq, g201_eq, g202_eq, g203_eq, g204_eq, g205_eq, g206_eq, g207_eq, g208_eq, g209_eq, g210_eq, g211_eq, g212_eq, g213_eq, g214_eq, g215_eq, g216_eq, g217_eq, g218_eq, g219_eq, g220_eq, g221_eq, g222_eq, g223_eq, g224_eq, g225_eq, g226_eq, g227_eq, g228_eq, g229_eq, g230_eq, g231_eq, g232_eq, g233_eq, g234_eq, g235_eq, g236_eq, g237_eq, g238_eq, g239_eq, g240_eq, g241_eq, g242_eq, g243_eq, g244_eq, g245_eq, g246_eq, g247_eq, g248_eq, g249_eq, g250_eq, g251_eq, g252_eq, g253_eq, g254_eq, g255_eq, g256_eq, g257_eq, g258_eq, g259_eq, g260_eq, g261_eq, g262_eq, g263_eq, g264_eq, g265_eq, g266_eq, g267_eq, g268_eq, g269_eq, g270_eq, g271_eq, g272_eq, g273_eq, g274_eq, g275_eq, g276_eq, g277_eq, g278_eq, g279_eq, g280_eq, g281_eq, g282_eq, g283_eq, g284_eq, g285_eq, g286_eq, g287_eq, g288_eq, g289_eq, g290_eq, g291_eq, g292_eq, g293_eq, g294_eq, g295_eq, g296_eq, g297_eq, g298_eq, g299_eq, g300_eq, g301_eq, g302_eq, g303_eq, g304_eq, g305_eq, g306_eq, g307_eq, g308_eq, g309_eq, g310_eq, g311_eq, g312_eq, g313_eq, g314_eq, g315_eq, g316_eq, g317_eq, g318_eq, g319_eq, g320_eq, g321_eq, g322_eq, g323_eq, g324_eq, g325_eq, g326_eq, g327_eq, g328_eq, g329_eq, g330_eq, g331_eq, g332_eq, g333_eq, g334_eq, g335_eq, g336_eq, g337_eq, g338_eq, g339_eq, g340_eq, g341_eq, g342_eq, g343_eq, g344_eq, g345_eq, g346_eq, g347_eq, g348_eq, g349_eq, g350_eq, g351_eq, g352_eq, g353_eq, g354_eq, g355_eq, g356_eq, g357_eq, g358_eq, g359_eq, g360_eq, g361_eq, g362_eq, g363_eq, g364_eq, g365_eq, g366_eq]

theorem source1_1_eq (x : Fin dimension → ℝ) : fa (C x) (axis2 x) = g15 x := by
  simp only [fa,fh,fk,qa,qh,qk,invH,invK,g0_eq, g1_eq, g2_eq, g3_eq, g4_eq, g5_eq, g6_eq, g7_eq, g8_eq, g9_eq, g10_eq, g11_eq, g12_eq, g13_eq, g14_eq, g15_eq, g16_eq, g17_eq, g18_eq, g19_eq, g20_eq, g21_eq, g22_eq, g23_eq, g24_eq, g25_eq, g26_eq, g27_eq, g28_eq, g29_eq, g30_eq, g31_eq, g32_eq, g33_eq, g34_eq, g35_eq, g36_eq, g37_eq, g38_eq, g39_eq, g40_eq, g41_eq, g42_eq, g43_eq, g44_eq, g45_eq, g46_eq, g47_eq, g48_eq, g49_eq, g50_eq, g51_eq, g52_eq, g53_eq, g54_eq, g55_eq, g56_eq, g57_eq, g58_eq, g59_eq, g60_eq, g61_eq, g62_eq, g63_eq, g64_eq, g65_eq, g66_eq, g67_eq, g68_eq, g69_eq, g70_eq, g71_eq, g72_eq, g73_eq, g74_eq, g75_eq, g76_eq, g77_eq, g78_eq, g79_eq, g80_eq, g81_eq, g82_eq, g83_eq, g84_eq, g85_eq, g86_eq, g87_eq, g88_eq, g89_eq, g90_eq, g91_eq, g92_eq, g93_eq, g94_eq, g95_eq, g96_eq, g97_eq, g98_eq, g99_eq, g100_eq, g101_eq, g102_eq, g103_eq, g104_eq, g105_eq, g106_eq, g107_eq, g108_eq, g109_eq, g110_eq, g111_eq, g112_eq, g113_eq, g114_eq, g115_eq, g116_eq, g117_eq, g118_eq, g119_eq, g120_eq, g121_eq, g122_eq, g123_eq, g124_eq, g125_eq, g126_eq, g127_eq, g128_eq, g129_eq, g130_eq, g131_eq, g132_eq, g133_eq, g134_eq, g135_eq, g136_eq, g137_eq, g138_eq, g139_eq, g140_eq, g141_eq, g142_eq, g143_eq, g144_eq, g145_eq, g146_eq, g147_eq, g148_eq, g149_eq, g150_eq, g151_eq, g152_eq, g153_eq, g154_eq, g155_eq, g156_eq, g157_eq, g158_eq, g159_eq, g160_eq, g161_eq, g162_eq, g163_eq, g164_eq, g165_eq, g166_eq, g167_eq, g168_eq, g169_eq, g170_eq, g171_eq, g172_eq, g173_eq, g174_eq, g175_eq, g176_eq, g177_eq, g178_eq, g179_eq, g180_eq, g181_eq, g182_eq, g183_eq, g184_eq, g185_eq, g186_eq, g187_eq, g188_eq, g189_eq, g190_eq, g191_eq, g192_eq, g193_eq, g194_eq, g195_eq, g196_eq, g197_eq, g198_eq, g199_eq, g200_eq, g201_eq, g202_eq, g203_eq, g204_eq, g205_eq, g206_eq, g207_eq, g208_eq, g209_eq, g210_eq, g211_eq, g212_eq, g213_eq, g214_eq, g215_eq, g216_eq, g217_eq, g218_eq, g219_eq, g220_eq, g221_eq, g222_eq, g223_eq, g224_eq, g225_eq, g226_eq, g227_eq, g228_eq, g229_eq, g230_eq, g231_eq, g232_eq, g233_eq, g234_eq, g235_eq, g236_eq, g237_eq, g238_eq, g239_eq, g240_eq, g241_eq, g242_eq, g243_eq, g244_eq, g245_eq, g246_eq, g247_eq, g248_eq, g249_eq, g250_eq, g251_eq, g252_eq, g253_eq, g254_eq, g255_eq, g256_eq, g257_eq, g258_eq, g259_eq, g260_eq, g261_eq, g262_eq, g263_eq, g264_eq, g265_eq, g266_eq, g267_eq, g268_eq, g269_eq, g270_eq, g271_eq, g272_eq, g273_eq, g274_eq, g275_eq, g276_eq, g277_eq, g278_eq, g279_eq, g280_eq, g281_eq, g282_eq, g283_eq, g284_eq, g285_eq, g286_eq, g287_eq, g288_eq, g289_eq, g290_eq, g291_eq, g292_eq, g293_eq, g294_eq, g295_eq, g296_eq, g297_eq, g298_eq, g299_eq, g300_eq, g301_eq, g302_eq, g303_eq, g304_eq, g305_eq, g306_eq, g307_eq, g308_eq, g309_eq, g310_eq, g311_eq, g312_eq, g313_eq, g314_eq, g315_eq, g316_eq, g317_eq, g318_eq, g319_eq, g320_eq, g321_eq, g322_eq, g323_eq, g324_eq, g325_eq, g326_eq, g327_eq, g328_eq, g329_eq, g330_eq, g331_eq, g332_eq, g333_eq, g334_eq, g335_eq, g336_eq, g337_eq, g338_eq, g339_eq, g340_eq, g341_eq, g342_eq, g343_eq, g344_eq, g345_eq, g346_eq, g347_eq, g348_eq, g349_eq, g350_eq, g351_eq, g352_eq, g353_eq, g354_eq, g355_eq, g356_eq, g357_eq, g358_eq, g359_eq, g360_eq, g361_eq, g362_eq, g363_eq, g364_eq, g365_eq, g366_eq]

def sourceA (x : Fin dimension → ℝ) : Fin 2 → Space := ![![v146 x, v147 x, v145 x], ![v199 x, v200 x, v198 x]]

theorem source1_0_actual {b t : ℝ} (hit : CoreIQuarterModel.Hit b t) :
    sourceA (actualInput b t) 0 = ReturnEventJet.source1 .i (4*t) ![0,b] (fluxAxis 0) := by
  rw [CoreIQuarterHigher.source_first b t hit.2.2.1 hit.2.2.2]
  have ha0 : sectionLinear .i (fluxAxis 0) = CoreIQuarterTensor.axis 1 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  have ha1 : sectionLinear .i (fluxAxis 1) = CoreIQuarterTensor.axis 2 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  simp only [ha0,ha1]
  have h := source1_0_eq (actualInput b t)
  simp only [context_actual,axis1_eq,axis2_eq] at h
  exact h.symm.trans (exact_reconstruction t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1)).1

theorem source1_1_actual {b t : ℝ} (hit : CoreIQuarterModel.Hit b t) :
    sourceA (actualInput b t) 1 = ReturnEventJet.source1 .i (4*t) ![0,b] (fluxAxis 1) := by
  rw [CoreIQuarterHigher.source_first b t hit.2.2.1 hit.2.2.2]
  have ha0 : sectionLinear .i (fluxAxis 0) = CoreIQuarterTensor.axis 1 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  have ha1 : sectionLinear .i (fluxAxis 1) = CoreIQuarterTensor.axis 2 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  simp only [ha0,ha1]
  have h := source1_1_eq (actualInput b t)
  simp only [context_actual,axis1_eq,axis2_eq] at h
  exact h.symm.trans (exact_reconstruction t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 1)).1

theorem source2_0_eq (x : Fin dimension → ℝ) : fh (C x) (axis1 x) (axis1 x) = g36 x := by
  simp only [fa,fh,fk,qa,qh,qk,invH,invK,g0_eq, g1_eq, g2_eq, g3_eq, g4_eq, g5_eq, g6_eq, g7_eq, g8_eq, g9_eq, g10_eq, g11_eq, g12_eq, g13_eq, g14_eq, g15_eq, g16_eq, g17_eq, g18_eq, g19_eq, g20_eq, g21_eq, g22_eq, g23_eq, g24_eq, g25_eq, g26_eq, g27_eq, g28_eq, g29_eq, g30_eq, g31_eq, g32_eq, g33_eq, g34_eq, g35_eq, g36_eq, g37_eq, g38_eq, g39_eq, g40_eq, g41_eq, g42_eq, g43_eq, g44_eq, g45_eq, g46_eq, g47_eq, g48_eq, g49_eq, g50_eq, g51_eq, g52_eq, g53_eq, g54_eq, g55_eq, g56_eq, g57_eq, g58_eq, g59_eq, g60_eq, g61_eq, g62_eq, g63_eq, g64_eq, g65_eq, g66_eq, g67_eq, g68_eq, g69_eq, g70_eq, g71_eq, g72_eq, g73_eq, g74_eq, g75_eq, g76_eq, g77_eq, g78_eq, g79_eq, g80_eq, g81_eq, g82_eq, g83_eq, g84_eq, g85_eq, g86_eq, g87_eq, g88_eq, g89_eq, g90_eq, g91_eq, g92_eq, g93_eq, g94_eq, g95_eq, g96_eq, g97_eq, g98_eq, g99_eq, g100_eq, g101_eq, g102_eq, g103_eq, g104_eq, g105_eq, g106_eq, g107_eq, g108_eq, g109_eq, g110_eq, g111_eq, g112_eq, g113_eq, g114_eq, g115_eq, g116_eq, g117_eq, g118_eq, g119_eq, g120_eq, g121_eq, g122_eq, g123_eq, g124_eq, g125_eq, g126_eq, g127_eq, g128_eq, g129_eq, g130_eq, g131_eq, g132_eq, g133_eq, g134_eq, g135_eq, g136_eq, g137_eq, g138_eq, g139_eq, g140_eq, g141_eq, g142_eq, g143_eq, g144_eq, g145_eq, g146_eq, g147_eq, g148_eq, g149_eq, g150_eq, g151_eq, g152_eq, g153_eq, g154_eq, g155_eq, g156_eq, g157_eq, g158_eq, g159_eq, g160_eq, g161_eq, g162_eq, g163_eq, g164_eq, g165_eq, g166_eq, g167_eq, g168_eq, g169_eq, g170_eq, g171_eq, g172_eq, g173_eq, g174_eq, g175_eq, g176_eq, g177_eq, g178_eq, g179_eq, g180_eq, g181_eq, g182_eq, g183_eq, g184_eq, g185_eq, g186_eq, g187_eq, g188_eq, g189_eq, g190_eq, g191_eq, g192_eq, g193_eq, g194_eq, g195_eq, g196_eq, g197_eq, g198_eq, g199_eq, g200_eq, g201_eq, g202_eq, g203_eq, g204_eq, g205_eq, g206_eq, g207_eq, g208_eq, g209_eq, g210_eq, g211_eq, g212_eq, g213_eq, g214_eq, g215_eq, g216_eq, g217_eq, g218_eq, g219_eq, g220_eq, g221_eq, g222_eq, g223_eq, g224_eq, g225_eq, g226_eq, g227_eq, g228_eq, g229_eq, g230_eq, g231_eq, g232_eq, g233_eq, g234_eq, g235_eq, g236_eq, g237_eq, g238_eq, g239_eq, g240_eq, g241_eq, g242_eq, g243_eq, g244_eq, g245_eq, g246_eq, g247_eq, g248_eq, g249_eq, g250_eq, g251_eq, g252_eq, g253_eq, g254_eq, g255_eq, g256_eq, g257_eq, g258_eq, g259_eq, g260_eq, g261_eq, g262_eq, g263_eq, g264_eq, g265_eq, g266_eq, g267_eq, g268_eq, g269_eq, g270_eq, g271_eq, g272_eq, g273_eq, g274_eq, g275_eq, g276_eq, g277_eq, g278_eq, g279_eq, g280_eq, g281_eq, g282_eq, g283_eq, g284_eq, g285_eq, g286_eq, g287_eq, g288_eq, g289_eq, g290_eq, g291_eq, g292_eq, g293_eq, g294_eq, g295_eq, g296_eq, g297_eq, g298_eq, g299_eq, g300_eq, g301_eq, g302_eq, g303_eq, g304_eq, g305_eq, g306_eq, g307_eq, g308_eq, g309_eq, g310_eq, g311_eq, g312_eq, g313_eq, g314_eq, g315_eq, g316_eq, g317_eq, g318_eq, g319_eq, g320_eq, g321_eq, g322_eq, g323_eq, g324_eq, g325_eq, g326_eq, g327_eq, g328_eq, g329_eq, g330_eq, g331_eq, g332_eq, g333_eq, g334_eq, g335_eq, g336_eq, g337_eq, g338_eq, g339_eq, g340_eq, g341_eq, g342_eq, g343_eq, g344_eq, g345_eq, g346_eq, g347_eq, g348_eq, g349_eq, g350_eq, g351_eq, g352_eq, g353_eq, g354_eq, g355_eq, g356_eq, g357_eq, g358_eq, g359_eq, g360_eq, g361_eq, g362_eq, g363_eq, g364_eq, g365_eq, g366_eq]

theorem source2_1_eq (x : Fin dimension → ℝ) : fh (C x) (axis1 x) (axis2 x) = g57 x := by
  simp only [fa,fh,fk,qa,qh,qk,invH,invK,g0_eq, g1_eq, g2_eq, g3_eq, g4_eq, g5_eq, g6_eq, g7_eq, g8_eq, g9_eq, g10_eq, g11_eq, g12_eq, g13_eq, g14_eq, g15_eq, g16_eq, g17_eq, g18_eq, g19_eq, g20_eq, g21_eq, g22_eq, g23_eq, g24_eq, g25_eq, g26_eq, g27_eq, g28_eq, g29_eq, g30_eq, g31_eq, g32_eq, g33_eq, g34_eq, g35_eq, g36_eq, g37_eq, g38_eq, g39_eq, g40_eq, g41_eq, g42_eq, g43_eq, g44_eq, g45_eq, g46_eq, g47_eq, g48_eq, g49_eq, g50_eq, g51_eq, g52_eq, g53_eq, g54_eq, g55_eq, g56_eq, g57_eq, g58_eq, g59_eq, g60_eq, g61_eq, g62_eq, g63_eq, g64_eq, g65_eq, g66_eq, g67_eq, g68_eq, g69_eq, g70_eq, g71_eq, g72_eq, g73_eq, g74_eq, g75_eq, g76_eq, g77_eq, g78_eq, g79_eq, g80_eq, g81_eq, g82_eq, g83_eq, g84_eq, g85_eq, g86_eq, g87_eq, g88_eq, g89_eq, g90_eq, g91_eq, g92_eq, g93_eq, g94_eq, g95_eq, g96_eq, g97_eq, g98_eq, g99_eq, g100_eq, g101_eq, g102_eq, g103_eq, g104_eq, g105_eq, g106_eq, g107_eq, g108_eq, g109_eq, g110_eq, g111_eq, g112_eq, g113_eq, g114_eq, g115_eq, g116_eq, g117_eq, g118_eq, g119_eq, g120_eq, g121_eq, g122_eq, g123_eq, g124_eq, g125_eq, g126_eq, g127_eq, g128_eq, g129_eq, g130_eq, g131_eq, g132_eq, g133_eq, g134_eq, g135_eq, g136_eq, g137_eq, g138_eq, g139_eq, g140_eq, g141_eq, g142_eq, g143_eq, g144_eq, g145_eq, g146_eq, g147_eq, g148_eq, g149_eq, g150_eq, g151_eq, g152_eq, g153_eq, g154_eq, g155_eq, g156_eq, g157_eq, g158_eq, g159_eq, g160_eq, g161_eq, g162_eq, g163_eq, g164_eq, g165_eq, g166_eq, g167_eq, g168_eq, g169_eq, g170_eq, g171_eq, g172_eq, g173_eq, g174_eq, g175_eq, g176_eq, g177_eq, g178_eq, g179_eq, g180_eq, g181_eq, g182_eq, g183_eq, g184_eq, g185_eq, g186_eq, g187_eq, g188_eq, g189_eq, g190_eq, g191_eq, g192_eq, g193_eq, g194_eq, g195_eq, g196_eq, g197_eq, g198_eq, g199_eq, g200_eq, g201_eq, g202_eq, g203_eq, g204_eq, g205_eq, g206_eq, g207_eq, g208_eq, g209_eq, g210_eq, g211_eq, g212_eq, g213_eq, g214_eq, g215_eq, g216_eq, g217_eq, g218_eq, g219_eq, g220_eq, g221_eq, g222_eq, g223_eq, g224_eq, g225_eq, g226_eq, g227_eq, g228_eq, g229_eq, g230_eq, g231_eq, g232_eq, g233_eq, g234_eq, g235_eq, g236_eq, g237_eq, g238_eq, g239_eq, g240_eq, g241_eq, g242_eq, g243_eq, g244_eq, g245_eq, g246_eq, g247_eq, g248_eq, g249_eq, g250_eq, g251_eq, g252_eq, g253_eq, g254_eq, g255_eq, g256_eq, g257_eq, g258_eq, g259_eq, g260_eq, g261_eq, g262_eq, g263_eq, g264_eq, g265_eq, g266_eq, g267_eq, g268_eq, g269_eq, g270_eq, g271_eq, g272_eq, g273_eq, g274_eq, g275_eq, g276_eq, g277_eq, g278_eq, g279_eq, g280_eq, g281_eq, g282_eq, g283_eq, g284_eq, g285_eq, g286_eq, g287_eq, g288_eq, g289_eq, g290_eq, g291_eq, g292_eq, g293_eq, g294_eq, g295_eq, g296_eq, g297_eq, g298_eq, g299_eq, g300_eq, g301_eq, g302_eq, g303_eq, g304_eq, g305_eq, g306_eq, g307_eq, g308_eq, g309_eq, g310_eq, g311_eq, g312_eq, g313_eq, g314_eq, g315_eq, g316_eq, g317_eq, g318_eq, g319_eq, g320_eq, g321_eq, g322_eq, g323_eq, g324_eq, g325_eq, g326_eq, g327_eq, g328_eq, g329_eq, g330_eq, g331_eq, g332_eq, g333_eq, g334_eq, g335_eq, g336_eq, g337_eq, g338_eq, g339_eq, g340_eq, g341_eq, g342_eq, g343_eq, g344_eq, g345_eq, g346_eq, g347_eq, g348_eq, g349_eq, g350_eq, g351_eq, g352_eq, g353_eq, g354_eq, g355_eq, g356_eq, g357_eq, g358_eq, g359_eq, g360_eq, g361_eq, g362_eq, g363_eq, g364_eq, g365_eq, g366_eq]

theorem source2_2_eq (x : Fin dimension → ℝ) : fh (C x) (axis2 x) (axis2 x) = g78 x := by
  simp only [fa,fh,fk,qa,qh,qk,invH,invK,g0_eq, g1_eq, g2_eq, g3_eq, g4_eq, g5_eq, g6_eq, g7_eq, g8_eq, g9_eq, g10_eq, g11_eq, g12_eq, g13_eq, g14_eq, g15_eq, g16_eq, g17_eq, g18_eq, g19_eq, g20_eq, g21_eq, g22_eq, g23_eq, g24_eq, g25_eq, g26_eq, g27_eq, g28_eq, g29_eq, g30_eq, g31_eq, g32_eq, g33_eq, g34_eq, g35_eq, g36_eq, g37_eq, g38_eq, g39_eq, g40_eq, g41_eq, g42_eq, g43_eq, g44_eq, g45_eq, g46_eq, g47_eq, g48_eq, g49_eq, g50_eq, g51_eq, g52_eq, g53_eq, g54_eq, g55_eq, g56_eq, g57_eq, g58_eq, g59_eq, g60_eq, g61_eq, g62_eq, g63_eq, g64_eq, g65_eq, g66_eq, g67_eq, g68_eq, g69_eq, g70_eq, g71_eq, g72_eq, g73_eq, g74_eq, g75_eq, g76_eq, g77_eq, g78_eq, g79_eq, g80_eq, g81_eq, g82_eq, g83_eq, g84_eq, g85_eq, g86_eq, g87_eq, g88_eq, g89_eq, g90_eq, g91_eq, g92_eq, g93_eq, g94_eq, g95_eq, g96_eq, g97_eq, g98_eq, g99_eq, g100_eq, g101_eq, g102_eq, g103_eq, g104_eq, g105_eq, g106_eq, g107_eq, g108_eq, g109_eq, g110_eq, g111_eq, g112_eq, g113_eq, g114_eq, g115_eq, g116_eq, g117_eq, g118_eq, g119_eq, g120_eq, g121_eq, g122_eq, g123_eq, g124_eq, g125_eq, g126_eq, g127_eq, g128_eq, g129_eq, g130_eq, g131_eq, g132_eq, g133_eq, g134_eq, g135_eq, g136_eq, g137_eq, g138_eq, g139_eq, g140_eq, g141_eq, g142_eq, g143_eq, g144_eq, g145_eq, g146_eq, g147_eq, g148_eq, g149_eq, g150_eq, g151_eq, g152_eq, g153_eq, g154_eq, g155_eq, g156_eq, g157_eq, g158_eq, g159_eq, g160_eq, g161_eq, g162_eq, g163_eq, g164_eq, g165_eq, g166_eq, g167_eq, g168_eq, g169_eq, g170_eq, g171_eq, g172_eq, g173_eq, g174_eq, g175_eq, g176_eq, g177_eq, g178_eq, g179_eq, g180_eq, g181_eq, g182_eq, g183_eq, g184_eq, g185_eq, g186_eq, g187_eq, g188_eq, g189_eq, g190_eq, g191_eq, g192_eq, g193_eq, g194_eq, g195_eq, g196_eq, g197_eq, g198_eq, g199_eq, g200_eq, g201_eq, g202_eq, g203_eq, g204_eq, g205_eq, g206_eq, g207_eq, g208_eq, g209_eq, g210_eq, g211_eq, g212_eq, g213_eq, g214_eq, g215_eq, g216_eq, g217_eq, g218_eq, g219_eq, g220_eq, g221_eq, g222_eq, g223_eq, g224_eq, g225_eq, g226_eq, g227_eq, g228_eq, g229_eq, g230_eq, g231_eq, g232_eq, g233_eq, g234_eq, g235_eq, g236_eq, g237_eq, g238_eq, g239_eq, g240_eq, g241_eq, g242_eq, g243_eq, g244_eq, g245_eq, g246_eq, g247_eq, g248_eq, g249_eq, g250_eq, g251_eq, g252_eq, g253_eq, g254_eq, g255_eq, g256_eq, g257_eq, g258_eq, g259_eq, g260_eq, g261_eq, g262_eq, g263_eq, g264_eq, g265_eq, g266_eq, g267_eq, g268_eq, g269_eq, g270_eq, g271_eq, g272_eq, g273_eq, g274_eq, g275_eq, g276_eq, g277_eq, g278_eq, g279_eq, g280_eq, g281_eq, g282_eq, g283_eq, g284_eq, g285_eq, g286_eq, g287_eq, g288_eq, g289_eq, g290_eq, g291_eq, g292_eq, g293_eq, g294_eq, g295_eq, g296_eq, g297_eq, g298_eq, g299_eq, g300_eq, g301_eq, g302_eq, g303_eq, g304_eq, g305_eq, g306_eq, g307_eq, g308_eq, g309_eq, g310_eq, g311_eq, g312_eq, g313_eq, g314_eq, g315_eq, g316_eq, g317_eq, g318_eq, g319_eq, g320_eq, g321_eq, g322_eq, g323_eq, g324_eq, g325_eq, g326_eq, g327_eq, g328_eq, g329_eq, g330_eq, g331_eq, g332_eq, g333_eq, g334_eq, g335_eq, g336_eq, g337_eq, g338_eq, g339_eq, g340_eq, g341_eq, g342_eq, g343_eq, g344_eq, g345_eq, g346_eq, g347_eq, g348_eq, g349_eq, g350_eq, g351_eq, g352_eq, g353_eq, g354_eq, g355_eq, g356_eq, g357_eq, g358_eq, g359_eq, g360_eq, g361_eq, g362_eq, g363_eq, g364_eq, g365_eq, g366_eq]

def sourceH (x : Fin dimension → ℝ) : Fin 3 → Space := ![![v486 x, v487 x, v488 x], ![v774 x, v775 x, v776 x], ![v936 x, v937 x, v938 x]]

theorem source2_0_actual {b t : ℝ} (hit : CoreIQuarterModel.Hit b t) :
    sourceH (actualInput b t) 0 = ReturnEventJet.source2 .i (4*t) ![0,b] (fluxAxis 0) (fluxAxis 0) := by
  rw [CoreIQuarterHigher.source_second b t hit.2.2.1 hit.2.2.2]
  have ha0 : sectionLinear .i (fluxAxis 0) = CoreIQuarterTensor.axis 1 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  have ha1 : sectionLinear .i (fluxAxis 1) = CoreIQuarterTensor.axis 2 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  simp only [ha0,ha1]
  have h := source2_0_eq (actualInput b t)
  simp only [context_actual,axis1_eq,axis2_eq] at h
  exact h.symm.trans (exact_reconstruction t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1)).2.1

theorem source2_1_actual {b t : ℝ} (hit : CoreIQuarterModel.Hit b t) :
    sourceH (actualInput b t) 1 = ReturnEventJet.source2 .i (4*t) ![0,b] (fluxAxis 0) (fluxAxis 1) := by
  rw [CoreIQuarterHigher.source_second b t hit.2.2.1 hit.2.2.2]
  have ha0 : sectionLinear .i (fluxAxis 0) = CoreIQuarterTensor.axis 1 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  have ha1 : sectionLinear .i (fluxAxis 1) = CoreIQuarterTensor.axis 2 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  simp only [ha0,ha1]
  have h := source2_1_eq (actualInput b t)
  simp only [context_actual,axis1_eq,axis2_eq] at h
  exact h.symm.trans (exact_reconstruction t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)).2.1

theorem source2_2_actual {b t : ℝ} (hit : CoreIQuarterModel.Hit b t) :
    sourceH (actualInput b t) 2 = ReturnEventJet.source2 .i (4*t) ![0,b] (fluxAxis 1) (fluxAxis 1) := by
  rw [CoreIQuarterHigher.source_second b t hit.2.2.1 hit.2.2.2]
  have ha0 : sectionLinear .i (fluxAxis 0) = CoreIQuarterTensor.axis 1 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  have ha1 : sectionLinear .i (fluxAxis 1) = CoreIQuarterTensor.axis 2 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  simp only [ha0,ha1]
  have h := source2_2_eq (actualInput b t)
  simp only [context_actual,axis1_eq,axis2_eq] at h
  exact h.symm.trans (exact_reconstruction t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 2)).2.1

theorem source3_0_eq (x : Fin dimension → ℝ) : fk (C x) (axis1 x) (axis1 x) (axis1 x) = g146 x := by
  simp only [fa,fh,fk,qa,qh,qk,invH,invK,g0_eq, g1_eq, g2_eq, g3_eq, g4_eq, g5_eq, g6_eq, g7_eq, g8_eq, g9_eq, g10_eq, g11_eq, g12_eq, g13_eq, g14_eq, g15_eq, g16_eq, g17_eq, g18_eq, g19_eq, g20_eq, g21_eq, g22_eq, g23_eq, g24_eq, g25_eq, g26_eq, g27_eq, g28_eq, g29_eq, g30_eq, g31_eq, g32_eq, g33_eq, g34_eq, g35_eq, g36_eq, g37_eq, g38_eq, g39_eq, g40_eq, g41_eq, g42_eq, g43_eq, g44_eq, g45_eq, g46_eq, g47_eq, g48_eq, g49_eq, g50_eq, g51_eq, g52_eq, g53_eq, g54_eq, g55_eq, g56_eq, g57_eq, g58_eq, g59_eq, g60_eq, g61_eq, g62_eq, g63_eq, g64_eq, g65_eq, g66_eq, g67_eq, g68_eq, g69_eq, g70_eq, g71_eq, g72_eq, g73_eq, g74_eq, g75_eq, g76_eq, g77_eq, g78_eq, g79_eq, g80_eq, g81_eq, g82_eq, g83_eq, g84_eq, g85_eq, g86_eq, g87_eq, g88_eq, g89_eq, g90_eq, g91_eq, g92_eq, g93_eq, g94_eq, g95_eq, g96_eq, g97_eq, g98_eq, g99_eq, g100_eq, g101_eq, g102_eq, g103_eq, g104_eq, g105_eq, g106_eq, g107_eq, g108_eq, g109_eq, g110_eq, g111_eq, g112_eq, g113_eq, g114_eq, g115_eq, g116_eq, g117_eq, g118_eq, g119_eq, g120_eq, g121_eq, g122_eq, g123_eq, g124_eq, g125_eq, g126_eq, g127_eq, g128_eq, g129_eq, g130_eq, g131_eq, g132_eq, g133_eq, g134_eq, g135_eq, g136_eq, g137_eq, g138_eq, g139_eq, g140_eq, g141_eq, g142_eq, g143_eq, g144_eq, g145_eq, g146_eq, g147_eq, g148_eq, g149_eq, g150_eq, g151_eq, g152_eq, g153_eq, g154_eq, g155_eq, g156_eq, g157_eq, g158_eq, g159_eq, g160_eq, g161_eq, g162_eq, g163_eq, g164_eq, g165_eq, g166_eq, g167_eq, g168_eq, g169_eq, g170_eq, g171_eq, g172_eq, g173_eq, g174_eq, g175_eq, g176_eq, g177_eq, g178_eq, g179_eq, g180_eq, g181_eq, g182_eq, g183_eq, g184_eq, g185_eq, g186_eq, g187_eq, g188_eq, g189_eq, g190_eq, g191_eq, g192_eq, g193_eq, g194_eq, g195_eq, g196_eq, g197_eq, g198_eq, g199_eq, g200_eq, g201_eq, g202_eq, g203_eq, g204_eq, g205_eq, g206_eq, g207_eq, g208_eq, g209_eq, g210_eq, g211_eq, g212_eq, g213_eq, g214_eq, g215_eq, g216_eq, g217_eq, g218_eq, g219_eq, g220_eq, g221_eq, g222_eq, g223_eq, g224_eq, g225_eq, g226_eq, g227_eq, g228_eq, g229_eq, g230_eq, g231_eq, g232_eq, g233_eq, g234_eq, g235_eq, g236_eq, g237_eq, g238_eq, g239_eq, g240_eq, g241_eq, g242_eq, g243_eq, g244_eq, g245_eq, g246_eq, g247_eq, g248_eq, g249_eq, g250_eq, g251_eq, g252_eq, g253_eq, g254_eq, g255_eq, g256_eq, g257_eq, g258_eq, g259_eq, g260_eq, g261_eq, g262_eq, g263_eq, g264_eq, g265_eq, g266_eq, g267_eq, g268_eq, g269_eq, g270_eq, g271_eq, g272_eq, g273_eq, g274_eq, g275_eq, g276_eq, g277_eq, g278_eq, g279_eq, g280_eq, g281_eq, g282_eq, g283_eq, g284_eq, g285_eq, g286_eq, g287_eq, g288_eq, g289_eq, g290_eq, g291_eq, g292_eq, g293_eq, g294_eq, g295_eq, g296_eq, g297_eq, g298_eq, g299_eq, g300_eq, g301_eq, g302_eq, g303_eq, g304_eq, g305_eq, g306_eq, g307_eq, g308_eq, g309_eq, g310_eq, g311_eq, g312_eq, g313_eq, g314_eq, g315_eq, g316_eq, g317_eq, g318_eq, g319_eq, g320_eq, g321_eq, g322_eq, g323_eq, g324_eq, g325_eq, g326_eq, g327_eq, g328_eq, g329_eq, g330_eq, g331_eq, g332_eq, g333_eq, g334_eq, g335_eq, g336_eq, g337_eq, g338_eq, g339_eq, g340_eq, g341_eq, g342_eq, g343_eq, g344_eq, g345_eq, g346_eq, g347_eq, g348_eq, g349_eq, g350_eq, g351_eq, g352_eq, g353_eq, g354_eq, g355_eq, g356_eq, g357_eq, g358_eq, g359_eq, g360_eq, g361_eq, g362_eq, g363_eq, g364_eq, g365_eq, g366_eq]

theorem source3_1_eq (x : Fin dimension → ℝ) : fk (C x) (axis1 x) (axis1 x) (axis2 x) = g214 x := by
  simp only [fa,fh,fk,qa,qh,qk,invH,invK,g0_eq, g1_eq, g2_eq, g3_eq, g4_eq, g5_eq, g6_eq, g7_eq, g8_eq, g9_eq, g10_eq, g11_eq, g12_eq, g13_eq, g14_eq, g15_eq, g16_eq, g17_eq, g18_eq, g19_eq, g20_eq, g21_eq, g22_eq, g23_eq, g24_eq, g25_eq, g26_eq, g27_eq, g28_eq, g29_eq, g30_eq, g31_eq, g32_eq, g33_eq, g34_eq, g35_eq, g36_eq, g37_eq, g38_eq, g39_eq, g40_eq, g41_eq, g42_eq, g43_eq, g44_eq, g45_eq, g46_eq, g47_eq, g48_eq, g49_eq, g50_eq, g51_eq, g52_eq, g53_eq, g54_eq, g55_eq, g56_eq, g57_eq, g58_eq, g59_eq, g60_eq, g61_eq, g62_eq, g63_eq, g64_eq, g65_eq, g66_eq, g67_eq, g68_eq, g69_eq, g70_eq, g71_eq, g72_eq, g73_eq, g74_eq, g75_eq, g76_eq, g77_eq, g78_eq, g79_eq, g80_eq, g81_eq, g82_eq, g83_eq, g84_eq, g85_eq, g86_eq, g87_eq, g88_eq, g89_eq, g90_eq, g91_eq, g92_eq, g93_eq, g94_eq, g95_eq, g96_eq, g97_eq, g98_eq, g99_eq, g100_eq, g101_eq, g102_eq, g103_eq, g104_eq, g105_eq, g106_eq, g107_eq, g108_eq, g109_eq, g110_eq, g111_eq, g112_eq, g113_eq, g114_eq, g115_eq, g116_eq, g117_eq, g118_eq, g119_eq, g120_eq, g121_eq, g122_eq, g123_eq, g124_eq, g125_eq, g126_eq, g127_eq, g128_eq, g129_eq, g130_eq, g131_eq, g132_eq, g133_eq, g134_eq, g135_eq, g136_eq, g137_eq, g138_eq, g139_eq, g140_eq, g141_eq, g142_eq, g143_eq, g144_eq, g145_eq, g146_eq, g147_eq, g148_eq, g149_eq, g150_eq, g151_eq, g152_eq, g153_eq, g154_eq, g155_eq, g156_eq, g157_eq, g158_eq, g159_eq, g160_eq, g161_eq, g162_eq, g163_eq, g164_eq, g165_eq, g166_eq, g167_eq, g168_eq, g169_eq, g170_eq, g171_eq, g172_eq, g173_eq, g174_eq, g175_eq, g176_eq, g177_eq, g178_eq, g179_eq, g180_eq, g181_eq, g182_eq, g183_eq, g184_eq, g185_eq, g186_eq, g187_eq, g188_eq, g189_eq, g190_eq, g191_eq, g192_eq, g193_eq, g194_eq, g195_eq, g196_eq, g197_eq, g198_eq, g199_eq, g200_eq, g201_eq, g202_eq, g203_eq, g204_eq, g205_eq, g206_eq, g207_eq, g208_eq, g209_eq, g210_eq, g211_eq, g212_eq, g213_eq, g214_eq, g215_eq, g216_eq, g217_eq, g218_eq, g219_eq, g220_eq, g221_eq, g222_eq, g223_eq, g224_eq, g225_eq, g226_eq, g227_eq, g228_eq, g229_eq, g230_eq, g231_eq, g232_eq, g233_eq, g234_eq, g235_eq, g236_eq, g237_eq, g238_eq, g239_eq, g240_eq, g241_eq, g242_eq, g243_eq, g244_eq, g245_eq, g246_eq, g247_eq, g248_eq, g249_eq, g250_eq, g251_eq, g252_eq, g253_eq, g254_eq, g255_eq, g256_eq, g257_eq, g258_eq, g259_eq, g260_eq, g261_eq, g262_eq, g263_eq, g264_eq, g265_eq, g266_eq, g267_eq, g268_eq, g269_eq, g270_eq, g271_eq, g272_eq, g273_eq, g274_eq, g275_eq, g276_eq, g277_eq, g278_eq, g279_eq, g280_eq, g281_eq, g282_eq, g283_eq, g284_eq, g285_eq, g286_eq, g287_eq, g288_eq, g289_eq, g290_eq, g291_eq, g292_eq, g293_eq, g294_eq, g295_eq, g296_eq, g297_eq, g298_eq, g299_eq, g300_eq, g301_eq, g302_eq, g303_eq, g304_eq, g305_eq, g306_eq, g307_eq, g308_eq, g309_eq, g310_eq, g311_eq, g312_eq, g313_eq, g314_eq, g315_eq, g316_eq, g317_eq, g318_eq, g319_eq, g320_eq, g321_eq, g322_eq, g323_eq, g324_eq, g325_eq, g326_eq, g327_eq, g328_eq, g329_eq, g330_eq, g331_eq, g332_eq, g333_eq, g334_eq, g335_eq, g336_eq, g337_eq, g338_eq, g339_eq, g340_eq, g341_eq, g342_eq, g343_eq, g344_eq, g345_eq, g346_eq, g347_eq, g348_eq, g349_eq, g350_eq, g351_eq, g352_eq, g353_eq, g354_eq, g355_eq, g356_eq, g357_eq, g358_eq, g359_eq, g360_eq, g361_eq, g362_eq, g363_eq, g364_eq, g365_eq, g366_eq]

theorem source3_2_eq (x : Fin dimension → ℝ) : fk (C x) (axis1 x) (axis2 x) (axis2 x) = g298 x := by
  simp only [fa,fh,fk,qa,qh,qk,invH,invK,g0_eq, g1_eq, g2_eq, g3_eq, g4_eq, g5_eq, g6_eq, g7_eq, g8_eq, g9_eq, g10_eq, g11_eq, g12_eq, g13_eq, g14_eq, g15_eq, g16_eq, g17_eq, g18_eq, g19_eq, g20_eq, g21_eq, g22_eq, g23_eq, g24_eq, g25_eq, g26_eq, g27_eq, g28_eq, g29_eq, g30_eq, g31_eq, g32_eq, g33_eq, g34_eq, g35_eq, g36_eq, g37_eq, g38_eq, g39_eq, g40_eq, g41_eq, g42_eq, g43_eq, g44_eq, g45_eq, g46_eq, g47_eq, g48_eq, g49_eq, g50_eq, g51_eq, g52_eq, g53_eq, g54_eq, g55_eq, g56_eq, g57_eq, g58_eq, g59_eq, g60_eq, g61_eq, g62_eq, g63_eq, g64_eq, g65_eq, g66_eq, g67_eq, g68_eq, g69_eq, g70_eq, g71_eq, g72_eq, g73_eq, g74_eq, g75_eq, g76_eq, g77_eq, g78_eq, g79_eq, g80_eq, g81_eq, g82_eq, g83_eq, g84_eq, g85_eq, g86_eq, g87_eq, g88_eq, g89_eq, g90_eq, g91_eq, g92_eq, g93_eq, g94_eq, g95_eq, g96_eq, g97_eq, g98_eq, g99_eq, g100_eq, g101_eq, g102_eq, g103_eq, g104_eq, g105_eq, g106_eq, g107_eq, g108_eq, g109_eq, g110_eq, g111_eq, g112_eq, g113_eq, g114_eq, g115_eq, g116_eq, g117_eq, g118_eq, g119_eq, g120_eq, g121_eq, g122_eq, g123_eq, g124_eq, g125_eq, g126_eq, g127_eq, g128_eq, g129_eq, g130_eq, g131_eq, g132_eq, g133_eq, g134_eq, g135_eq, g136_eq, g137_eq, g138_eq, g139_eq, g140_eq, g141_eq, g142_eq, g143_eq, g144_eq, g145_eq, g146_eq, g147_eq, g148_eq, g149_eq, g150_eq, g151_eq, g152_eq, g153_eq, g154_eq, g155_eq, g156_eq, g157_eq, g158_eq, g159_eq, g160_eq, g161_eq, g162_eq, g163_eq, g164_eq, g165_eq, g166_eq, g167_eq, g168_eq, g169_eq, g170_eq, g171_eq, g172_eq, g173_eq, g174_eq, g175_eq, g176_eq, g177_eq, g178_eq, g179_eq, g180_eq, g181_eq, g182_eq, g183_eq, g184_eq, g185_eq, g186_eq, g187_eq, g188_eq, g189_eq, g190_eq, g191_eq, g192_eq, g193_eq, g194_eq, g195_eq, g196_eq, g197_eq, g198_eq, g199_eq, g200_eq, g201_eq, g202_eq, g203_eq, g204_eq, g205_eq, g206_eq, g207_eq, g208_eq, g209_eq, g210_eq, g211_eq, g212_eq, g213_eq, g214_eq, g215_eq, g216_eq, g217_eq, g218_eq, g219_eq, g220_eq, g221_eq, g222_eq, g223_eq, g224_eq, g225_eq, g226_eq, g227_eq, g228_eq, g229_eq, g230_eq, g231_eq, g232_eq, g233_eq, g234_eq, g235_eq, g236_eq, g237_eq, g238_eq, g239_eq, g240_eq, g241_eq, g242_eq, g243_eq, g244_eq, g245_eq, g246_eq, g247_eq, g248_eq, g249_eq, g250_eq, g251_eq, g252_eq, g253_eq, g254_eq, g255_eq, g256_eq, g257_eq, g258_eq, g259_eq, g260_eq, g261_eq, g262_eq, g263_eq, g264_eq, g265_eq, g266_eq, g267_eq, g268_eq, g269_eq, g270_eq, g271_eq, g272_eq, g273_eq, g274_eq, g275_eq, g276_eq, g277_eq, g278_eq, g279_eq, g280_eq, g281_eq, g282_eq, g283_eq, g284_eq, g285_eq, g286_eq, g287_eq, g288_eq, g289_eq, g290_eq, g291_eq, g292_eq, g293_eq, g294_eq, g295_eq, g296_eq, g297_eq, g298_eq, g299_eq, g300_eq, g301_eq, g302_eq, g303_eq, g304_eq, g305_eq, g306_eq, g307_eq, g308_eq, g309_eq, g310_eq, g311_eq, g312_eq, g313_eq, g314_eq, g315_eq, g316_eq, g317_eq, g318_eq, g319_eq, g320_eq, g321_eq, g322_eq, g323_eq, g324_eq, g325_eq, g326_eq, g327_eq, g328_eq, g329_eq, g330_eq, g331_eq, g332_eq, g333_eq, g334_eq, g335_eq, g336_eq, g337_eq, g338_eq, g339_eq, g340_eq, g341_eq, g342_eq, g343_eq, g344_eq, g345_eq, g346_eq, g347_eq, g348_eq, g349_eq, g350_eq, g351_eq, g352_eq, g353_eq, g354_eq, g355_eq, g356_eq, g357_eq, g358_eq, g359_eq, g360_eq, g361_eq, g362_eq, g363_eq, g364_eq, g365_eq, g366_eq]

theorem source3_3_eq (x : Fin dimension → ℝ) : fk (C x) (axis2 x) (axis2 x) (axis2 x) = g366 x := by
  simp only [fa,fh,fk,qa,qh,qk,invH,invK,g0_eq, g1_eq, g2_eq, g3_eq, g4_eq, g5_eq, g6_eq, g7_eq, g8_eq, g9_eq, g10_eq, g11_eq, g12_eq, g13_eq, g14_eq, g15_eq, g16_eq, g17_eq, g18_eq, g19_eq, g20_eq, g21_eq, g22_eq, g23_eq, g24_eq, g25_eq, g26_eq, g27_eq, g28_eq, g29_eq, g30_eq, g31_eq, g32_eq, g33_eq, g34_eq, g35_eq, g36_eq, g37_eq, g38_eq, g39_eq, g40_eq, g41_eq, g42_eq, g43_eq, g44_eq, g45_eq, g46_eq, g47_eq, g48_eq, g49_eq, g50_eq, g51_eq, g52_eq, g53_eq, g54_eq, g55_eq, g56_eq, g57_eq, g58_eq, g59_eq, g60_eq, g61_eq, g62_eq, g63_eq, g64_eq, g65_eq, g66_eq, g67_eq, g68_eq, g69_eq, g70_eq, g71_eq, g72_eq, g73_eq, g74_eq, g75_eq, g76_eq, g77_eq, g78_eq, g79_eq, g80_eq, g81_eq, g82_eq, g83_eq, g84_eq, g85_eq, g86_eq, g87_eq, g88_eq, g89_eq, g90_eq, g91_eq, g92_eq, g93_eq, g94_eq, g95_eq, g96_eq, g97_eq, g98_eq, g99_eq, g100_eq, g101_eq, g102_eq, g103_eq, g104_eq, g105_eq, g106_eq, g107_eq, g108_eq, g109_eq, g110_eq, g111_eq, g112_eq, g113_eq, g114_eq, g115_eq, g116_eq, g117_eq, g118_eq, g119_eq, g120_eq, g121_eq, g122_eq, g123_eq, g124_eq, g125_eq, g126_eq, g127_eq, g128_eq, g129_eq, g130_eq, g131_eq, g132_eq, g133_eq, g134_eq, g135_eq, g136_eq, g137_eq, g138_eq, g139_eq, g140_eq, g141_eq, g142_eq, g143_eq, g144_eq, g145_eq, g146_eq, g147_eq, g148_eq, g149_eq, g150_eq, g151_eq, g152_eq, g153_eq, g154_eq, g155_eq, g156_eq, g157_eq, g158_eq, g159_eq, g160_eq, g161_eq, g162_eq, g163_eq, g164_eq, g165_eq, g166_eq, g167_eq, g168_eq, g169_eq, g170_eq, g171_eq, g172_eq, g173_eq, g174_eq, g175_eq, g176_eq, g177_eq, g178_eq, g179_eq, g180_eq, g181_eq, g182_eq, g183_eq, g184_eq, g185_eq, g186_eq, g187_eq, g188_eq, g189_eq, g190_eq, g191_eq, g192_eq, g193_eq, g194_eq, g195_eq, g196_eq, g197_eq, g198_eq, g199_eq, g200_eq, g201_eq, g202_eq, g203_eq, g204_eq, g205_eq, g206_eq, g207_eq, g208_eq, g209_eq, g210_eq, g211_eq, g212_eq, g213_eq, g214_eq, g215_eq, g216_eq, g217_eq, g218_eq, g219_eq, g220_eq, g221_eq, g222_eq, g223_eq, g224_eq, g225_eq, g226_eq, g227_eq, g228_eq, g229_eq, g230_eq, g231_eq, g232_eq, g233_eq, g234_eq, g235_eq, g236_eq, g237_eq, g238_eq, g239_eq, g240_eq, g241_eq, g242_eq, g243_eq, g244_eq, g245_eq, g246_eq, g247_eq, g248_eq, g249_eq, g250_eq, g251_eq, g252_eq, g253_eq, g254_eq, g255_eq, g256_eq, g257_eq, g258_eq, g259_eq, g260_eq, g261_eq, g262_eq, g263_eq, g264_eq, g265_eq, g266_eq, g267_eq, g268_eq, g269_eq, g270_eq, g271_eq, g272_eq, g273_eq, g274_eq, g275_eq, g276_eq, g277_eq, g278_eq, g279_eq, g280_eq, g281_eq, g282_eq, g283_eq, g284_eq, g285_eq, g286_eq, g287_eq, g288_eq, g289_eq, g290_eq, g291_eq, g292_eq, g293_eq, g294_eq, g295_eq, g296_eq, g297_eq, g298_eq, g299_eq, g300_eq, g301_eq, g302_eq, g303_eq, g304_eq, g305_eq, g306_eq, g307_eq, g308_eq, g309_eq, g310_eq, g311_eq, g312_eq, g313_eq, g314_eq, g315_eq, g316_eq, g317_eq, g318_eq, g319_eq, g320_eq, g321_eq, g322_eq, g323_eq, g324_eq, g325_eq, g326_eq, g327_eq, g328_eq, g329_eq, g330_eq, g331_eq, g332_eq, g333_eq, g334_eq, g335_eq, g336_eq, g337_eq, g338_eq, g339_eq, g340_eq, g341_eq, g342_eq, g343_eq, g344_eq, g345_eq, g346_eq, g347_eq, g348_eq, g349_eq, g350_eq, g351_eq, g352_eq, g353_eq, g354_eq, g355_eq, g356_eq, g357_eq, g358_eq, g359_eq, g360_eq, g361_eq, g362_eq, g363_eq, g364_eq, g365_eq, g366_eq]

def sourceK (x : Fin dimension → ℝ) : Fin 4 → Space := ![![v2132 x, v2133 x, v2134 x], ![v3328 x, v3329 x, v3330 x], ![v4438 x, v4439 x, v4440 x], ![v4977 x, v4978 x, v4979 x]]

theorem source3_0_actual {b t : ℝ} (hit : CoreIQuarterModel.Hit b t) :
    sourceK (actualInput b t) 0 = ReturnEventJet.source3 .i (4*t) ![0,b] (fluxAxis 0) (fluxAxis 0) (fluxAxis 0) := by
  rw [CoreIQuarterHigher.source_third b t hit.2.2.1 hit.2.2.2]
  have ha0 : sectionLinear .i (fluxAxis 0) = CoreIQuarterTensor.axis 1 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  have ha1 : sectionLinear .i (fluxAxis 1) = CoreIQuarterTensor.axis 2 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  simp only [ha0,ha1]
  have h := source3_0_eq (actualInput b t)
  simp only [context_actual,axis1_eq,axis2_eq] at h
  exact h.symm.trans (exact_reconstruction t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1)).2.2

theorem source3_1_actual {b t : ℝ} (hit : CoreIQuarterModel.Hit b t) :
    sourceK (actualInput b t) 1 = ReturnEventJet.source3 .i (4*t) ![0,b] (fluxAxis 0) (fluxAxis 0) (fluxAxis 1) := by
  rw [CoreIQuarterHigher.source_third b t hit.2.2.1 hit.2.2.2]
  have ha0 : sectionLinear .i (fluxAxis 0) = CoreIQuarterTensor.axis 1 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  have ha1 : sectionLinear .i (fluxAxis 1) = CoreIQuarterTensor.axis 2 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  simp only [ha0,ha1]
  have h := source3_1_eq (actualInput b t)
  simp only [context_actual,axis1_eq,axis2_eq] at h
  exact h.symm.trans (exact_reconstruction t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)).2.2

theorem source3_2_actual {b t : ℝ} (hit : CoreIQuarterModel.Hit b t) :
    sourceK (actualInput b t) 2 = ReturnEventJet.source3 .i (4*t) ![0,b] (fluxAxis 0) (fluxAxis 1) (fluxAxis 1) := by
  rw [CoreIQuarterHigher.source_third b t hit.2.2.1 hit.2.2.2]
  have ha0 : sectionLinear .i (fluxAxis 0) = CoreIQuarterTensor.axis 1 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  have ha1 : sectionLinear .i (fluxAxis 1) = CoreIQuarterTensor.axis 2 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  simp only [ha0,ha1]
  have h := source3_2_eq (actualInput b t)
  simp only [context_actual,axis1_eq,axis2_eq] at h
  exact h.symm.trans (exact_reconstruction t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 2)).2.2

theorem source3_3_actual {b t : ℝ} (hit : CoreIQuarterModel.Hit b t) :
    sourceK (actualInput b t) 3 = ReturnEventJet.source3 .i (4*t) ![0,b] (fluxAxis 1) (fluxAxis 1) (fluxAxis 1) := by
  rw [CoreIQuarterHigher.source_third b t hit.2.2.1 hit.2.2.2]
  have ha0 : sectionLinear .i (fluxAxis 0) = CoreIQuarterTensor.axis 1 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  have ha1 : sectionLinear .i (fluxAxis 1) = CoreIQuarterTensor.axis 2 := by
    ext i; fin_cases i <;> simp [sectionLinear,Foundations.Dynamics.chartLinear,e₁,e₂,
      fluxAxis,CoreIQuarterTensor.axis,Pi.single_apply]
  simp only [ha0,ha1]
  have h := source3_3_eq (actualInput b t)
  simp only [context_actual,axis1_eq,axis2_eq] at h
  exact h.symm.trans (exact_reconstruction t (chart .i ![0,b]) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 2)).2.2

end ABCFlow.KAM.CoreIAffineQuarter









