/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIScaledAffineBlock3
import ABCFlow.KAMExactCanonicalTwist

set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.CoreIIAffineEvent
open CoreIIAffine CoreIIAffineScaled

def endpoint (x : Fin dimension → ℝ) : Fin 7 → Space :=
  ![![v0 x,v1 x,v2 x], ![v3 x,v4 x,v5 x], ![v6 x,v7 x,v8 x],
    ![v9 x,v10 x,v11 x], ![v12 x,v13 x,v14 x],
    ![v15 x,v16 x,v17 x], ![v18 x,v19 x,v20 x]]
def pi (x : Fin dimension → ℝ) : ℝ := v21 x
def rows (x : Fin dimension → ℝ) : Fin 2 → Space :=
  ![![v23 x,v24 x,v25 x], ![v26 x,v27 x,v28 x]]
def U (x : Fin dimension → ℝ) : Fin 2 → Space :=
  ![![v67 x,v68 x,v69 x], ![v70 x,v71 x,v72 x]]
def field (x : Fin dimension → ℝ) : Space := ![v73 x,v74 x,v75 x]
def speed (x : Fin dimension → ℝ) : ℝ := v76 x
def sine (x : Fin dimension → ℝ) : Space := ![v77 x,v78 x,v79 x]
def cosine (x : Fin dimension → ℝ) : Space := ![v80 x,v81 x,v82 x]
def source2 (x : Fin dimension → ℝ) : Fin 3 → Space :=
  ![![v104 x,v105 x,v106 x], ![v128 x,v129 x,v130 x],
    ![v152 x,v153 x,v154 x]]
def firstTimes (x : Fin dimension → ℝ) : Plane := ![v162 x,v169 x]
def remainder2 (x : Fin dimension → ℝ) : Fin 3 → Space :=
  ![![v207 x,v208 x,v209 x], ![v273 x,v274 x,v275 x],
    ![v324 x,v325 x,v326 x]]
def P (x : Fin dimension → ℝ) : ExactCanonicalTwist.Packet :=
  ⟨![![v1107 x,v1108 x],![v1109 x,v1110 x]],
    ![![v238 x,v244 x],![v304 x,v310 x],![v355 x,v361 x]],
    ![![v563 x,v582 x],![v736 x,v755 x],
      ![v894 x,v918 x],![v1087 x,v1106 x]]⟩
def G (x : Fin dimension → ℝ) : Fin 6 → ℝ :=
  ![v1111 x,v1112 x,v1113 x,v1114 x,v1115 x,v1116 x]
def Z (x : Fin dimension → ℝ) : ℂ := ⟨v1117 x,v1118 x⟩
def observable (x : Fin dimension → ℝ) : ℝ := v1582 x

end ABCFlow.KAM.CoreIIAffineEvent
