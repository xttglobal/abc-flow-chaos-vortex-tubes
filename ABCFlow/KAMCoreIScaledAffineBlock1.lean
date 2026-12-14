/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIScaledAffineBlock0

import ABCFlow.RationalAffineScaled

set_option autoImplicit false

set_option maxRecDepth 65536

set_option maxHeartbeats 4000000

set_option linter.unusedVariables false

noncomputable section

namespace ABCFlow.KAM.CoreIAffineScaled

open RationalAffineArithmetic CoreIAffine

def m160 : Model dimension := ⟨27414953129615240624243,![0, -13573508723, 12792550732, 0, 8023977826, -2869577421, 46749627394, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v160 (x : Fin dimension → ℝ) : ℝ := v148 x*v20 x

theorem h160 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m160.Mem u ((D : ℝ)*v160 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h148 hu hx) (h20 hu hx) (by decide +kernel)

def m161 : Model dimension := ⟨547543450157905157622616,![91207907667, 0, -26327361968, -63784264735, 0, 91066422019, 0, -132799248814, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v161 (x : Fin dimension → ℝ) : ℝ := v7 x*v32 x

theorem h161 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m161.Mem u ((D : ℝ)*v161 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h7 hu hx) (h32 hu hx) (by decide +kernel)

def m162 : Model dimension := ⟨574958403287520398246859,![91207907667, -13573508723, -13534811236, -63784264735, 8023977826, 88196844598, 46749627394, -132799248814, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],6⟩

def v162 (x : Fin dimension → ℝ) : ℝ := v160 x+v161 x

theorem h162 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m162.Mem u ((D : ℝ)*v162 x) := by simpa only [v162,mul_add,mul_neg] using (round_mem (b := m162) hu (add_mem (h160 hu hx) (h161 hu hx)) (by decide +kernel))

def m163 : Model dimension := ⟨-688797322586339257559465,![-104019043070, 31858306343, 0, 30992981503, -123731378181, 0, 0, 0, -110011602311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v163 (x : Fin dimension → ℝ) : ℝ := v149 x*v44 x

theorem h163 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m163.Mem u ((D : ℝ)*v163 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h149 hu hx) (h44 hu hx) (by decide +kernel)

def m164 : Model dimension := ⟨-113838919298818859312606,![-12811135403, 18284797620, -13534811236, -32791283232, -115707400355, 88196844598, 46749627394, -132799248814, -110011602311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v164 (x : Fin dimension → ℝ) : ℝ := v162 x+v163 x

theorem h164 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m164.Mem u ((D : ℝ)*v164 x) := by simpa only [v164,mul_add,mul_neg] using (round_mem (b := m164) hu (add_mem (h162 hu hx) (h163 hu hx)) (by decide +kernel))

def m165 : Model dimension := ⟨-143996484067053207429955,![0, 0, 0, -162790005368, 0, 15072397078, 182282301241, 34924397160, -40071117506, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v165 (x : Fin dimension → ℝ) : ℝ := -(v154 x)

theorem h165 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m165.Mem u ((D : ℝ)*v165 x) := by simpa only [v165,mul_add,mul_neg] using (round_mem (b := m165) hu (neg_mem (h154 hu hx)) (by decide +kernel))

def m166 : Model dimension := ⟨1239296394269956928181052,![187152912454, 0, -23016584814, 0, 0, 0, -146552899692, -300574557454, 211661047023, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v166 (x : Fin dimension → ℝ) : ℝ := -(v159 x)

theorem h166 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m166.Mem u ((D : ℝ)*v166 x) := by simpa only [v166,mul_add,mul_neg] using (round_mem (b := m166) hu (neg_mem (h159 hu hx)) (by decide +kernel))

def m167 : Model dimension := ⟨-153982229071966069386433,![-21745694977, 0, 0, -174079027412, 0, 16117624778, 194923058346, 37346304381, -42849935087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],13⟩

def v167 (x : Fin dimension → ℝ) : ℝ := v165 x*v0 x

theorem h167 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m167.Mem u ((D : ℝ)*v167 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h165 hu hx) (h0 hu hx) (by decide +kernel)

def m168 : Model dimension := ⟨250890613997950944574787,![37888360956, 0, -4659615829, 162790005369, 0, 0, -29669050242, -60850120779, 42849935086, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v168 (x : Fin dimension → ℝ) : ℝ := v166 x*v3 x

theorem h168 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m168.Mem u ((D : ℝ)*v168 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h166 hu hx) (h3 hu hx) (by decide +kernel)

def m169 : Model dimension := ⟨96908384925984875188354,![16142665979, 0, -4659615829, -11289022043, 0, 16117624778, 165254008104, -23503816398, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],18⟩

def v169 (x : Fin dimension → ℝ) : ℝ := v167 x+v168 x

theorem h169 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m169.Mem u ((D : ℝ)*v169 x) := by simpa only [v169,mul_add,mul_neg] using (round_mem (b := m169) hu (add_mem (h167 hu hx) (h168 hu hx)) (by decide +kernel))

def m170 : Model dimension := ⟨-10074036871216870079544,![-1133705864, 1618090953, -1197746678, -2901824775, -10239385832, 7804872621, -13041802255, -11751908199, -9735343104, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v170 (x : Fin dimension → ℝ) : ℝ := v164 x*v6 x

theorem h170 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m170.Mem u ((D : ℝ)*v170 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h164 hu hx) (h6 hu hx) (by decide +kernel)

def m171 : Model dimension := ⟨86834348054768005108810,![15008960115, 1618090953, -5857362507, -14190846818, -10239385832, 23922497399, 152212205849, -35255724597, -9735343105, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],22⟩

def v171 (x : Fin dimension → ℝ) : ℝ := v169 x+v170 x

theorem h171 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m171.Mem u ((D : ℝ)*v171 x) := by simpa only [v171,mul_add,mul_neg] using (round_mem (b := m171) hu (add_mem (h169 hu hx) (h170 hu hx)) (by decide +kernel))

def m172 : Model dimension := ⟨-36900051384243130736804,![0, -24611020436, 0, -41716015511, 0, 3862401435, 46711045244, 8949607750, -10268488877, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v172 (x : Fin dimension → ℝ) : ℝ := v165 x*v1 x

theorem h172 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m172.Mem u ((D : ℝ)*v172 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h165 hu hx) (h1 hu hx) (by decide +kernel)

def m173 : Model dimension := ⟨927109248613310609756189,![140007827702, 0, -17218551390, 0, 155740153866, 0, -109635232817, -224857793020, 158342197374, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v173 (x : Fin dimension → ℝ) : ℝ := v166 x*v4 x

theorem h173 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m173.Mem u ((D : ℝ)*v173 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h166 hu hx) (h4 hu hx) (by decide +kernel)

def m174 : Model dimension := ⟨890209197229067479019385,![140007827702, -24611020436, -17218551390, -41716015511, 155740153866, 3862401435, -62924187573, -215908185270, 148073708497, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],13⟩

def v174 (x : Fin dimension → ℝ) : ℝ := v172 x+v173 x

theorem h174 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m174.Mem u ((D : ℝ)*v174 x) := by simpa only [v174,mul_add,mul_neg] using (round_mem (b := m174) hu (add_mem (h172 hu hx) (h173 hu hx)) (by decide +kernel))

def m175 : Model dimension := ⟨76612605387160313230703,![8621783018, -12305510218, 9108810577, 22068249223, 77870076933, -59355711502, -31462093787, 70791392789, 74036854248, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v175 (x : Fin dimension → ℝ) : ℝ := v164 x*v7 x

theorem h175 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m175.Mem u ((D : ℝ)*v175 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h164 hu hx) (h7 hu hx) (by decide +kernel)

def m176 : Model dimension := ⟨966821802616227792250088,![148629610720, -36916530654, -8109740813, -19647766288, 233610230799, -55493310067, -94386281360, -145116792481, 222110562745, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],22⟩

def v176 (x : Fin dimension → ℝ) : ℝ := v174 x+v175 x

theorem h176 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m176.Mem u ((D : ℝ)*v176 x) := by simpa only [v176,mul_add,mul_neg] using (round_mem (b := m176) hu (add_mem (h174 hu hx) (h175 hu hx)) (by decide +kernel))

def m177 : Model dimension := ⟨-85941666276552307119604,![0, 0, -23016584815, -97158235530, 0, 8995684360, 108791855599, 20843987303, -23915713153, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],8⟩

def v177 (x : Fin dimension → ℝ) : ℝ := v165 x*v2 x

theorem h177 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m177.Mem u ((D : ℝ)*v177 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h165 hu hx) (h2 hu hx) (by decide +kernel)

def m178 : Model dimension := ⟨919977391463906287726943,![138930807029, 0, -17086096398, 0, 0, 129719607197, -108791855599, -223128057651, 157124138192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v178 (x : Fin dimension → ℝ) : ℝ := v166 x*v5 x

theorem h178 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m178.Mem u ((D : ℝ)*v178 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h166 hu hx) (h5 hu hx) (by decide +kernel)

def m179 : Model dimension := ⟨834035725187353980607339,![138930807029, 0, -40102681213, -97158235530, 0, 138715291557, 0, -202284070348, 133208425039, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],18⟩

def v179 (x : Fin dimension → ℝ) : ℝ := v177 x+v178 x

theorem h179 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m179.Mem u ((D : ℝ)*v179 x) := by simpa only [v179,mul_add,mul_neg] using (round_mem (b := m179) hu (add_mem (h177 hu hx) (h178 hu hx)) (by decide +kernel))

def m180 : Model dimension := ⟨-86701544493458748844869,![-9757165941, 13925994767, -10308329048, -24974366584, -88124609597, 67172129648, 35605265093, -101142035173, -97634178283, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v180 (x : Fin dimension → ℝ) : ℝ := v164 x*v8 x

theorem h180 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m180.Mem u ((D : ℝ)*v180 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h164 hu hx) (h8 hu hx) (by decide +kernel)

def m181 : Model dimension := ⟨747334180693895231762470,![129173641088, 13925994767, -50411010261, -122132602114, -88124609597, 205887421205, 35605265093, -303426105521, 35574246756, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],29⟩

def v181 (x : Fin dimension → ℝ) : ℝ := v179 x+v180 x

theorem h181 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m181.Mem u ((D : ℝ)*v181 x) := by simpa only [v181,mul_add,mul_neg] using (round_mem (b := m181) hu (add_mem (h179 hu hx) (h180 hu hx)) (by decide +kernel))

def m182 : Model dimension := ⟨-86834348054768005108810,![-15008960115, -1618090953, 5857362507, 14190846818, 10239385832, -23922497399, -152212205849, 35255724597, 9735343105, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],22⟩

def v182 (x : Fin dimension → ℝ) : ℝ := -(v171 x)

theorem h182 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m182.Mem u ((D : ℝ)*v182 x) := by simpa only [v182,mul_add,mul_neg] using (round_mem (b := m182) hu (neg_mem (h171 hu hx)) (by decide +kernel))

def m183 : Model dimension := ⟨-747334180693895231762470,![-129173641088, -13925994767, 50411010261, 122132602114, 88124609597, -205887421205, -35605265093, 303426105521, -35574246756, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],29⟩

def v183 (x : Fin dimension → ℝ) : ℝ := -(v181 x)

theorem h183 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m183.Mem u ((D : ℝ)*v183 x) := by simpa only [v183,mul_add,mul_neg] using (round_mem (b := m183) hu (neg_mem (h181 hu hx)) (by decide +kernel))

def m184 : Model dimension := ⟨-92856062147030068095476,![-16049788643, -1730300940, 6263553872, 15174941525, 2638462810, -31698355323, -162767687700, 48222165477, 2508582170, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],28⟩

def v184 (x : Fin dimension → ℝ) : ℝ := v182 x*v12 x

theorem h184 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m184.Mem u ((D : ℝ)*v184 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h182 hu hx) (h12 hu hx) (by decide +kernel)

def m185 : Model dimension := ⟨-85557720922188567542047,![-13152796845, 3266883534, 717661661, -94985474818, -20673053584, 13866309101, 116658426077, 12841934262, -43464273867, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],8⟩

def v185 (x : Fin dimension → ℝ) : ℝ := v176 x*v24 x

theorem h185 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m185.Mem u ((D : ℝ)*v185 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h176 hu hx) (h24 hu hx) (by decide +kernel)

def m186 : Model dimension := ⟨-178413783069218635637523,![-29202585488, 1536582594, 6981215533, -79810533293, -18034590774, -17832046222, -46109261623, 61064099739, -40955691697, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],36⟩

def v186 (x : Fin dimension → ℝ) : ℝ := v184 x+v185 x

theorem h186 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m186.Mem u ((D : ℝ)*v186 x) := by simpa only [v186,mul_add,mul_neg] using (round_mem (b := m186) hu (add_mem (h184 hu hx) (h185 hu hx)) (by decide +kernel))

def m187 : Model dimension := ⟨151294825291894707965715,![26150688628, 2819262118, -10205508041, 41340566980, -9529480671, 41681087559, 91575412997, -86122492967, 7201864423, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v187 (x : Fin dimension → ℝ) : ℝ := v183 x*v36 x

theorem h187 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m187.Mem u ((D : ℝ)*v187 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h183 hu hx) (h36 hu hx) (by decide +kernel)

def m188 : Model dimension := ⟨-27118957777323927671808,![-3051896860, 4355844712, -3224292508, -38469966313, -27564071445, 23849041337, 45466151374, -25058393228, -33753827274, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],47⟩

def v188 (x : Fin dimension → ℝ) : ℝ := v186 x+v187 x

theorem h188 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m188.Mem u ((D : ℝ)*v188 x) := by simpa only [v188,mul_add,mul_neg] using (round_mem (b := m188) hu (add_mem (h186 hu hx) (h187 hu hx)) (by decide +kernel))

def m189 : Model dimension := ⟨51825491505679719194429,![8957823170, 12269030481, 5845068093, -8469547221, -6111190046, 14277704774, 90845069469, -29500946375, -3103601428, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],17⟩

def v189 (x : Fin dimension → ℝ) : ℝ := v182 x*v16 x

theorem h189 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m189.Mem u ((D : ℝ)*v189 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h182 hu hx) (h16 hu hx) (by decide +kernel)

def m190 : Model dimension := ⟨736346972134744065016467,![224398467553, -28116221102, -19852165614, -14964053537, 177921293917, -42264593880, -158962758331, -110523273741, 294924621967, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],23⟩

def v190 (x : Fin dimension → ℝ) : ℝ := v176 x*v28 x

theorem h190 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m190.Mem u ((D : ℝ)*v190 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h176 hu hx) (h28 hu hx) (by decide +kernel)

def m191 : Model dimension := ⟨788172463640423784210896,![233356290723, -15847190621, -14007097521, -23433600758, 171810103871, -27986889106, -68117688862, -140024220116, 291821020539, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],40⟩

def v191 (x : Fin dimension → ℝ) : ℝ := v189 x+v190 x

theorem h191 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m191.Mem u ((D : ℝ)*v191 x) := by simpa only [v191,mul_add,mul_neg] using (round_mem (b := m191) hu (add_mem (h189 hu hx) (h190 hu hx)) (by decide +kernel))

def m192 : Model dimension := ⟨-554774913640892582206949,![-171843700609, -21641104182, 37422032320, 90663729214, 65418288019, -152838153626, -55330858886, 355687655065, -26408131973, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],27⟩

def v192 (x : Fin dimension → ℝ) : ℝ := v183 x*v40 x

theorem h192 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m192.Mem u ((D : ℝ)*v192 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h183 hu hx) (h40 hu hx) (by decide +kernel)

def m193 : Model dimension := ⟨233397549999531202003947,![61512590114, -37488294803, 23414934799, 67230128456, 237228391890, -180825042732, -123448547748, 215663434949, 265412888566, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],67⟩

def v193 (x : Fin dimension → ℝ) : ℝ := v191 x+v192 x

theorem h193 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m193.Mem u ((D : ℝ)*v193 x) := by simpa only [v193,mul_add,mul_neg] using (round_mem (b := m193) hu (add_mem (h191 hu hx) (h192 hu hx)) (by decide +kernel))

def m194 : Model dimension := ⟨22251875980848543667005,![3846145293, -10602553897, 8882332894, -3636498350, 3888906174, 3801150259, 39005384427, -9034512597, -2494746057, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v194 (x : Fin dimension → ℝ) : ℝ := v182 x*v20 x

theorem h194 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m194.Mem u ((D : ℝ)*v194 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h182 hu hx) (h20 hu hx) (by decide +kernel)

def m195 : Model dimension := ⟨-650662688119076645425449,![-208411595197, 24844504961, 36743397552, 89019575890, -157217659275, -70870508084, 63521148763, 97662342772, -149478482409, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],20⟩

def v195 (x : Fin dimension → ℝ) : ℝ := v176 x*v32 x

theorem h195 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m195.Mem u ((D : ℝ)*v195 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h176 hu hx) (h32 hu hx) (by decide +kernel)

def m196 : Model dimension := ⟨-628410812138228101758444,![-204565449904, 14241951064, 45625730446, 85383077540, -153328753101, -67069357825, 102526533190, 88627830175, -151973228466, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],29⟩

def v196 (x : Fin dimension → ℝ) : ℝ := v194 x+v195 x

theorem h196 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m196.Mem u ((D : ℝ)*v196 x) := by simpa only [v196,mul_add,mul_neg] using (round_mem (b := m196) hu (add_mem (h194 hu hx) (h195 hu hx)) (by decide +kernel))

def m197 : Model dimension := ⟨-559075644801106329793816,![-181062991527, 15440466925, 37712135742, 116522625192, -34503537589, -154022986958, -26636057944, 226991016838, -26612853336, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],27⟩

def v197 (x : Fin dimension → ℝ) : ℝ := v183 x*v44 x

theorem h197 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m197.Mem u ((D : ℝ)*v197 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h183 hu hx) (h44 hu hx) (by decide +kernel)

def m198 : Model dimension := ⟨-1187486456939334431552260,![-385628441431, 29682417989, 83337866188, 201905702732, -187832290690, -221092344783, 75890475246, 315618847013, -178586081802, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],56⟩

def v198 (x : Fin dimension → ℝ) : ℝ := v196 x+v197 x

theorem h198 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m198.Mem u ((D : ℝ)*v198 x) := by simpa only [v198,mul_add,mul_neg] using (round_mem (b := m198) hu (add_mem (h196 hu hx) (h197 hu hx)) (by decide +kernel))

def m199 : Model dimension := ⟨27118957777323927671808,![3051896860, -4355844712, 3224292508, 38469966313, 27564071445, -23849041337, -45466151374, 25058393228, 33753827274, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],47⟩

def v199 (x : Fin dimension → ℝ) : ℝ := -(v188 x)

theorem h199 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m199.Mem u ((D : ℝ)*v199 x) := by simpa only [v199,mul_add,mul_neg] using (round_mem (b := m199) hu (neg_mem (h188 hu hx)) (by decide +kernel))

def m200 : Model dimension := ⟨-233397549999531202003947,![-61512590114, 37488294803, -23414934799, -67230128456, -237228391890, 180825042732, 123448547748, -215663434949, -265412888566, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],67⟩

def v200 (x : Fin dimension → ℝ) : ℝ := -(v193 x)

theorem h200 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m200.Mem u ((D : ℝ)*v200 x) := by simpa only [v200,mul_add,mul_neg] using (round_mem (b := m200) hu (neg_mem (h193 hu hx)) (by decide +kernel))

def m201 : Model dimension := ⟨64861678069528729389076,![10804435598, 0, -3118723959, 65771172151, 10895768474, 3998475031, -82107115444, -15731321637, 18049606839, -222197366945, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14⟩

def v201 (x : Fin dimension → ℝ) : ℝ := v135 x*v45 x

theorem h201 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m201.Mem u ((D : ℝ)*v201 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h135 hu hx) (h45 hu hx) (by decide +kernel)

def m202 : Model dimension := ⟨-823632316678510853174956,![-257413142934, -23406457588, 56397639346, 64759979591, -120222510440, -145430075486, 129056960497, 217432768028, -131997047038, 0, 0, 0, 605949934578, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],47⟩

def v202 (x : Fin dimension → ℝ) : ℝ := v140 x*v48 x

theorem h202 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m202.Mem u ((D : ℝ)*v202 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h140 hu hx) (h48 hu hx) (by decide +kernel)

def m203 : Model dimension := ⟨-758770638608982123785880,![-246608707336, -23406457588, 53278915387, 130531151742, -109326741966, -141431600455, 46949845053, 201701446391, -113947440199, -222197366945, 0, 0, 605949934578, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],61⟩

def v203 (x : Fin dimension → ℝ) : ℝ := v201 x+v202 x

theorem h203 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m203.Mem u ((D : ℝ)*v203 x) := by simpa only [v203,mul_add,mul_neg] using (round_mem (b := m203) hu (add_mem (h201 hu hx) (h202 hu hx)) (by decide +kernel))

def m204 : Model dimension := ⟨-155424826895566980806822,![-43381239040, 24964322592, -11005899451, -26664395963, -184084863498, 94565606292, 63827492301, -181311456451, -150199372509, 0, 0, 0, 0, 0, 0, 120257307782, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],42⟩

def v204 (x : Fin dimension → ℝ) : ℝ := v145 x*v51 x

theorem h204 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m204.Mem u ((D : ℝ)*v204 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h145 hu hx) (h51 hu hx) (by decide +kernel)

def m205 : Model dimension := ⟨-914195465504549104592702,![-289989946376, 1557865004, 42273015936, 103866755779, -293411605464, -46865994163, 110777337354, 20389989940, -264146812708, -222197366945, 0, 0, 605949934578, 0, 0, 120257307782, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],103⟩

def v205 (x : Fin dimension → ℝ) : ℝ := v203 x+v204 x

theorem h205 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m205.Mem u ((D : ℝ)*v205 x) := by simpa only [v205,mul_add,mul_neg] using (round_mem (b := m205) hu (add_mem (h203 hu hx) (h204 hu hx)) (by decide +kernel))

def m206 : Model dimension := ⟨219288816714790117952864,![106088504523, -373686357, -20684059223, 197449092814, 107218045157, 24760103539, -304165626860, -58076496433, 124384463454, 53298664797, 0, 0, -145349708193, 0, 0, -28846219129, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],63⟩

def v206 (x : Fin dimension → ℝ) : ℝ := v135 x*v205 x

theorem h206 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m206.Mem u ((D : ℝ)*v206 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h135 hu hx) (h205 hu hx) (by decide +kernel)

def m207 : Model dimension := ⟨185606256688531005762002,![30917652868, 0, -8924448100, 188208838011, 31179008320, 11441917710, -234955289450, -45016284016, 51650220280, 0, 0, 0, -136551343142, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],32⟩

def v207 (x : Fin dimension → ℝ) : ℝ := v135 x*v48 x

theorem h207 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m207.Mem u ((D : ℝ)*v207 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h135 hu hx) (h48 hu hx) (by decide +kernel)

def m208 : Model dimension := ⟨-3387927146124954191597766,![-1058842589168, -96280065085, 231985911007, 266383540805, -494522978820, -598211714895, 530862583960, 894387413340, -542956328708, 0, 0, 0, 0, 0, 0, 0, 0, 0, 826063056319, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],178⟩

def v208 (x : Fin dimension → ℝ) : ℝ := v140 x*v54 x

theorem h208 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m208.Mem u ((D : ℝ)*v208 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h140 hu hx) (h54 hu hx) (by decide +kernel)

def m209 : Model dimension := ⟨-3202320889436423185835764,![-1027924936300, -96280065085, 223061462907, 454592378816, -463343970500, -586769797185, 295907294510, 849371129324, -491306108428, 0, 0, 0, -136551343142, 0, 0, 0, 0, 0, 826063056319, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],210⟩

def v209 (x : Fin dimension → ℝ) : ℝ := v207 x+v208 x

theorem h209 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m209.Mem u ((D : ℝ)*v209 x) := by simpa only [v209,mul_add,mul_neg] using (round_mem (b := m209) hu (add_mem (h207 hu hx) (h208 hu hx)) (by decide +kernel))

def m210 : Model dimension := ⟨-29058159908581850454167,![-8110538105, 4667319195, -2057658307, -4985164193, -34416428232, 17679945761, 11933160969, -33897913223, -28081211166, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 99214759520, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v210 (x : Fin dimension → ℝ) : ℝ := v145 x*v57 x

theorem h210 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m210.Mem u ((D : ℝ)*v210 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h145 hu hx) (h57 hu hx) (by decide +kernel)

def m211 : Model dimension := ⟨-3231379049345005036289931,![-1036035474405, -91612745890, 221003804600, 449607214623, -497760398732, -569089851424, 307840455479, 815473216101, -519387319594, 0, 0, 0, -136551343142, 0, 0, 0, 0, 0, 826063056319, 0, 0, 99214759520, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],221⟩

def v211 (x : Fin dimension → ℝ) : ℝ := v209 x+v210 x

theorem h211 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m211.Mem u ((D : ℝ)*v211 x) := by simpa only [v211,mul_add,mul_neg] using (round_mem (b := m211) hu (add_mem (h209 hu hx) (h210 hu hx)) (by decide +kernel))

def m212 : Model dimension := ⟨-3439585368215636894354779,![-2177777529147, -195263716178, 470766836799, 749021886392, -1031895755977, -1213090909060, 866632469164, 1776041114711, -1104088005555, 0, 0, 0, -145349708192, 0, 0, 0, 0, 0, 879288489017, 0, 0, 105607429505, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],424⟩

def v212 (x : Fin dimension → ℝ) : ℝ := v140 x*v211 x

theorem h212 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m212.Mem u ((D : ℝ)*v212 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h140 hu hx) (h211 hu hx) (by decide +kernel)

def m213 : Model dimension := ⟨-3220296551500846776401915,![-2071689024624, -195637402535, 450082777576, 946470979206, -924677710820, -1188330805521, 562466842304, 1717964618278, -979703542101, 53298664797, 0, 0, -290699416385, 0, 0, -28846219129, 0, 0, 879288489017, 0, 0, 105607429505, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],487⟩

def v213 (x : Fin dimension → ℝ) : ℝ := v206 x+v212 x

theorem h213 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m213.Mem u ((D : ℝ)*v213 x) := by simpa only [v213,mul_add,mul_neg] using (round_mem (b := m213) hu (add_mem (h206 hu hx) (h212 hu hx)) (by decide +kernel))

def m214 : Model dimension := ⟨196599095876380344129954,![32748802271, 0, -9453013378, 199355819406, 33025636934, 12119584313, -248870907164, -47682448292, 54709290463, 0, 0, 0, 0, 0, 0, -152115195845, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],34⟩

def v214 (x : Fin dimension → ℝ) : ℝ := v135 x*v51 x

theorem h214 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m214.Mem u ((D : ℝ)*v214 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h135 hu hx) (h51 hu hx) (by decide +kernel)

def m215 : Model dimension := ⟨-163106023541064845396377,![-50976185976, -4635240926, 11168569402, 12824585123, -23807972588, -28799891451, 25557481428, 43058769626, -26139714319, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 556901226809, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],12⟩

def v215 (x : Fin dimension → ℝ) : ℝ := v140 x*v57 x

theorem h215 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m215.Mem u ((D : ℝ)*v215 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h140 hu hx) (h57 hu hx) (by decide +kernel)

def m216 : Model dimension := ⟨33493072335315498733577,![-18227383705, -4635240926, 1715556024, 212180404529, 9217664346, -16680307138, -223313425736, -4623678666, 28569576144, 0, 0, 0, 0, 0, 0, -152115195845, 0, 0, 0, 0, 0, 556901226809, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],46⟩

def v216 (x : Fin dimension → ℝ) : ℝ := v214 x+v215 x

theorem h216 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m216.Mem u ((D : ℝ)*v216 x) := by simpa only [v216,mul_add,mul_neg] using (round_mem (b := m216) hu (add_mem (h214 hu hx) (h215 hu hx)) (by decide +kernel))

def m217 : Model dimension := ⟨-609364470810042412381061,![-170082131013, 97876069927, -43150146786, -104541442059, -721730097245, 370757502426, 250244486972, -710856572394, -588877356166, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 192697195111, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],156⟩

def v217 (x : Fin dimension → ℝ) : ℝ := v145 x*v60 x

theorem h217 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m217.Mem u ((D : ℝ)*v217 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h145 hu hx) (h60 hu hx) (by decide +kernel)

def m218 : Model dimension := ⟨-575871398474726913647484,![-188309514718, 93240829001, -41434590762, 107638962470, -712512432899, 354077195288, 26931061236, -715480251060, -560307780022, 0, 0, 0, 0, 0, 0, -152115195845, 0, 0, 0, 0, 0, 556901226809, 0, 0, 192697195111, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],202⟩

def v218 (x : Fin dimension → ℝ) : ℝ := v216 x+v217 x

theorem h218 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m218.Mem u ((D : ℝ)*v218 x) := by simpa only [v218,mul_add,mul_neg] using (round_mem (b := m218) hu (add_mem (h216 hu hx) (h217 hu hx)) (by decide +kernel))

def m219 : Model dimension := ⟨-109204819796488311173105,![-66190483832, 35222104043, -15590390053, 1677034318, -264458587923, 133588913973, 49953612184, -263072731944, -211786731325, 0, 0, 0, 0, 0, 0, -28846219129, 0, 0, 0, 0, 0, 105607429505, 0, 0, 36541947600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],72⟩

def v219 (x : Fin dimension → ℝ) : ℝ := v145 x*v218 x

theorem h219 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m219.Mem u ((D : ℝ)*v219 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h145 hu hx) (h218 hu hx) (by decide +kernel)

def m220 : Model dimension := ⟨-3329501371297335087575020,![-2137879508456, -160415298492, 434492387523, 948148013524, -1189136298743, -1054741891548, 612420454488, 1454891886334, -1191490273426, 53298664797, 0, 0, -290699416385, 0, 0, -57692438258, 0, 0, 879288489017, 0, 0, 211214859010, 0, 0, 36541947600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],559⟩

def v220 (x : Fin dimension → ℝ) : ℝ := v213 x+v219 x

theorem h220 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m220.Mem u ((D : ℝ)*v220 x) := by simpa only [v220,mul_add,mul_neg] using (round_mem (b := m220) hu (add_mem (h213 hu hx) (h219 hu hx)) (by decide +kernel))

def m221 : Model dimension := ⟨-530777750271719069326932,![-88415134952, 0, 25521222017, -538220345603, -89162532487, -32720423597, 671901056429, 128732955354, -147704006375, 0, -238600299661, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],84⟩

def v221 (x : Fin dimension → ℝ) : ℝ := v135 x*v46 x

theorem h221 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m221.Mem u ((D : ℝ)*v221 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h135 hu hx) (h46 hu hx) (by decide +kernel)

def m222 : Model dimension := ⟨-84214528278424402223307,![-26319907519, -2393256972, 5766530158, 6621560400, -12292477845, -14869893952, 13195780240, 22232005254, -13496397392, 0, 0, 0, 0, 589287102440, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],8⟩

def v222 (x : Fin dimension → ℝ) : ℝ := v140 x*v49 x

theorem h222 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m222.Mem u ((D : ℝ)*v222 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h140 hu hx) (h49 hu hx) (by decide +kernel)

def m223 : Model dimension := ⟨-614992278550143471550239,![-114735042471, -2393256972, 31287752175, -531598785203, -101455010332, -47590317549, 685096836669, 150964960608, -161200403767, 0, -238600299661, 0, 0, 589287102440, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],92⟩

def v223 (x : Fin dimension → ℝ) : ℝ := v221 x+v222 x

theorem h223 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m223.Mem u ((D : ℝ)*v223 x) := by simpa only [v223,mul_add,mul_neg] using (round_mem (b := m223) hu (add_mem (h221 hu hx) (h222 hu hx)) (by decide +kernel))

def m224 : Model dimension := ⟨-27567200960659219696278,![-7694390648, 4427841494, -1952080938, -4729378032, -32650539346, 16772797015, 11320876737, -32158629070, -26640378946, 0, 0, 0, 0, 0, 0, 0, 121321728830, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v224 (x : Fin dimension → ℝ) : ℝ := v145 x*v52 x

theorem h224 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m224.Mem u ((D : ℝ)*v224 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h145 hu hx) (h52 hu hx) (by decide +kernel)

def m225 : Model dimension := ⟨-642559479510802691246517,![-122429433119, 2034584522, 29335671237, -536328163235, -134105549678, -30817520534, 696417713406, 118806331538, -187840782713, 0, -238600299661, 0, 0, 589287102440, 0, 0, 121321728830, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],103⟩

def v225 (x : Fin dimension → ℝ) : ℝ := v223 x+v224 x

theorem h225 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m225.Mem u ((D : ℝ)*v225 x) := by simpa only [v225,mul_add,mul_neg] using (round_mem (b := m225) hu (add_mem (h223 hu hx) (h224 hu hx)) (by decide +kernel))

def m226 : Model dimension := ⟨154131269785973564596572,![55041906252, -488037459, -14447817601, 284941983833, 58059700881, 16893828779, -362162014597, -65880624454, 87948932640, 0, 57233249731, 0, 0, -141352780970, 0, 0, -29101542680, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],54⟩

def v226 (x : Fin dimension → ℝ) : ℝ := v135 x*v225 x

theorem h226 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m226.Mem u ((D : ℝ)*v226 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h135 hu hx) (h225 hu hx) (by decide +kernel)

def m227 : Model dimension := ⟨18977816965200449894156,![3161259580, 0, -912504490, 19243924977, 3187982580, 1169910023, -24023643156, -4602812501, 5281117373, 0, 0, 0, 0, -132796359473, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],6⟩

def v227 (x : Fin dimension → ℝ) : ℝ := v135 x*v49 x

theorem h227 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m227.Mem u ((D : ℝ)*v227 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h135 hu hx) (h49 hu hx) (by decide +kernel)

def m228 : Model dimension := ⟨-1054567473774892767827775,![-329588242670, -29969305901, 72210760613, 82917785881, -153931246454, -186206665536, 165242754623, 278397921319, -169007200934, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 800390753954, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],58⟩

def v228 (x : Fin dimension → ℝ) : ℝ := v140 x*v55 x

theorem h228 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m228.Mem u ((D : ℝ)*v228 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h140 hu hx) (h55 hu hx) (by decide +kernel)

def m229 : Model dimension := ⟨-1035589656809692317933619,![-326426983090, -29969305901, 71298256123, 102161710858, -150743263874, -185036755513, 141219111467, 273795108818, -163726083561, 0, 0, 0, 0, -132796359473, 0, 0, 0, 0, 0, 800390753954, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],64⟩

def v229 (x : Fin dimension → ℝ) : ℝ := v227 x+v228 x

theorem h229 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m229.Mem u ((D : ℝ)*v229 x) := by simpa only [v229,mul_add,mul_neg] using (round_mem (b := m229) hu (add_mem (h227 hu hx) (h228 hu hx)) (by decide +kernel))

def m230 : Model dimension := ⟨-22106507825333902346400,![-6170234958, 3550745423, -1565399860, -3792551613, -26182904988, 13450330666, 9078362744, -25788435547, -21363276833, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 85508623474, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v230 (x : Fin dimension → ℝ) : ℝ := v145 x*v58 x

theorem h230 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m230.Mem u ((D : ℝ)*v230 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h145 hu hx) (h58 hu hx) (by decide +kernel)

def m231 : Model dimension := ⟨-1057696164635026220280019,![-332597218048, -26418560478, 69732856263, 98369159245, -176926168862, -171586424847, 150297474211, 248006673271, -185089360394, 0, 0, 0, 0, -132796359473, 0, 0, 0, 0, 0, 800390753954, 0, 0, 85508623474, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],74⟩

def v231 (x : Fin dimension → ℝ) : ℝ := v229 x+v230 x

theorem h231 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m231.Mem u ((D : ℝ)*v231 x) := by simpa only [v231,mul_add,mul_neg] using (round_mem (b := m231) hu (add_mem (h229 hu hx) (h230 hu hx)) (by decide +kernel))

def m232 : Model dimension := ⟨-1125846332584800672467952,![-705892651588, -60115727935, 151317459030, 193229594568, -352661544267, -381434680734, 336393152130, 561201407358, -377445659311, 0, 0, 0, 0, -141352780971, 0, 0, 0, 0, 0, 851962052150, 0, 0, 91018170777, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],143⟩

def v232 (x : Fin dimension → ℝ) : ℝ := v140 x*v231 x

theorem h232 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m232.Mem u ((D : ℝ)*v232 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h140 hu hx) (h231 hu hx) (by decide +kernel)

def m233 : Model dimension := ⟨-971715062798827107871380,![-650850745336, -60603765394, 136869641429, 478171578401, -294601843386, -364540851955, -25768862467, 495320782904, -289496726671, 0, 57233249731, 0, 0, -282705561941, 0, 0, -29101542680, 0, 0, 851962052150, 0, 0, 91018170777, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],197⟩

def v233 (x : Fin dimension → ℝ) : ℝ := v226 x+v232 x

theorem h233 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m233.Mem u ((D : ℝ)*v233 x) := by simpa only [v233,mul_add,mul_neg] using (round_mem (b := m233) hu (add_mem (h226 hu hx) (h232 hu hx)) (by decide +kernel))

def m234 : Model dimension := ⟨34870148437415864978445,![5808549583, 0, -1676650537, 35359099611, 5857650855, 2149611635, -44141431251, -8457282280, 9703610644, 0, 0, 0, 0, 0, 0, 0, -153461597318, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v234 (x : Fin dimension → ℝ) : ℝ := v135 x*v52 x

theorem h234 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m234.Mem u ((D : ℝ)*v234 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h135 hu hx) (h52 hu hx) (by decide +kernel)

def m235 : Model dimension := ⟨-124085785098345475287915,![-38781032857, -3526341314, 8496686221, 9756529398, -18112335192, -21910025540, 19443304909, 32757718682, -19886248852, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 479967472036, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],12⟩

def v235 (x : Fin dimension → ℝ) : ℝ := v140 x*v58 x

theorem h235 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m235.Mem u ((D : ℝ)*v235 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h140 hu hx) (h58 hu hx) (by decide +kernel)

def m236 : Model dimension := ⟨-89215636660929610309470,![-32972483274, -3526341314, 6820035684, 45115629009, -12254684337, -19760413905, -24698126342, 24300436402, -10182638208, 0, 0, 0, 0, 0, 0, 0, -153461597318, 0, 0, 0, 0, 0, 479967472036, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],21⟩

def v236 (x : Fin dimension → ℝ) : ℝ := v234 x+v235 x

theorem h236 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m236.Mem u ((D : ℝ)*v236 x) := by simpa only [v236,mul_add,mul_neg] using (round_mem (b := m236) hu (add_mem (h234 hu hx) (h235 hu hx)) (by decide +kernel))

def m237 : Model dimension := ⟨-248072077161871221952969,![-69240380018, 39845316119, -17566410672, -42558786939, -293816087006, 150935258217, 101874448963, -289389478588, -239731779477, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 185294964968, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],66⟩

def v237 (x : Fin dimension → ℝ) : ℝ := v145 x*v61 x

theorem h237 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m237.Mem u ((D : ℝ)*v237 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h145 hu hx) (h61 hu hx) (by decide +kernel)

def m238 : Model dimension := ⟨-337287713822800832262439,![-102212863292, 36318974805, -10746374988, 2556842070, -306070771343, 131174844312, 77176322621, -265089042186, -249914417685, 0, 0, 0, 0, 0, 0, 0, -153461597318, 0, 0, 0, 0, 0, 479967472036, 0, 0, 185294964968, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],87⟩

def v238 (x : Fin dimension → ℝ) : ℝ := v236 x+v237 x

theorem h238 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m238.Mem u ((D : ℝ)*v238 x) := by simpa only [v238,mul_add,mul_neg] using (round_mem (b := m238) hu (add_mem (h236 hu hx) (h237 hu hx)) (by decide +kernel))

def m239 : Model dimension := ⟨-63961231804786328968975,![-37235510949, 17160761580, -6567083394, -10488206390, -133796995771, 63791345001, 40901878904, -124884138037, -109203106355, 0, 0, 0, 0, 0, 0, 0, -29101542680, 0, 0, 0, 0, 0, 91018170777, 0, 0, 35138232793, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],37⟩

def v239 (x : Fin dimension → ℝ) : ℝ := v145 x*v238 x

theorem h239 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m239.Mem u ((D : ℝ)*v239 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h145 hu hx) (h238 hu hx) (by decide +kernel)

def m240 : Model dimension := ⟨-1035676294603613436840355,![-688086256285, -43443003814, 130302558035, 467683372011, -428398839157, -300749506954, 15133016437, 370436644867, -398699833026, 0, 57233249731, 0, 0, -282705561941, 0, 0, -58203085360, 0, 0, 851962052150, 0, 0, 182036341554, 0, 0, 35138232793, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],234⟩

def v240 (x : Fin dimension → ℝ) : ℝ := v233 x+v239 x

theorem h240 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m240.Mem u ((D : ℝ)*v240 x) := by simpa only [v240,mul_add,mul_neg] using (round_mem (b := m240) hu (add_mem (h233 hu hx) (h239 hu hx)) (by decide +kernel))

def m241 : Model dimension := ⟨261841860814331707121968,![43616718011, 0, -12590061019, 265513422046, 43985422164, 16141551896, -331460432937, -63506197388, 72864945562, 0, 0, -219536381632, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],44⟩

def v241 (x : Fin dimension → ℝ) : ℝ := v135 x*v47 x

theorem h241 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m241.Mem u ((D : ℝ)*v241 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h135 hu hx) (h47 hu hx) (by decide +kernel)

def m242 : Model dimension := ⟨-231654289985168749195993,![-72399853250, -6583285046, 15862363381, 18214349762, -33813705136, -40903568494, 36298476816, 61154998993, -37125403645, 0, 0, 0, 0, 0, 571013682402, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],16⟩

def v242 (x : Fin dimension → ℝ) : ℝ := v140 x*v50 x

theorem h242 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m242.Mem u ((D : ℝ)*v242 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h140 hu hx) (h50 hu hx) (by decide +kernel)

def m243 : Model dimension := ⟨30187570829162957925975,![-28783135239, -6583285046, 3272302362, 283727771808, 10171717028, -24762016598, -295161956121, -2351198395, 35739541917, 0, 0, -219536381632, 0, 0, 571013682402, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],60⟩

def v243 (x : Fin dimension → ℝ) : ℝ := v241 x+v242 x

theorem h243 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m243.Mem u ((D : ℝ)*v243 x) := by simpa only [v243,mul_add,mul_neg] using (round_mem (b := m243) hu (add_mem (h241 hu hx) (h242 hu hx)) (by decide +kernel))

def m244 : Model dimension := ⟨-71961206323376698765299,![-20085377320, 11558402893, -5095696852, -12345531520, -85230713187, 43783578476, 29551928314, -83946634441, -69541837367, 0, 0, 0, 0, 0, 0, 0, 0, 113407272156, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],22⟩

def v244 (x : Fin dimension → ℝ) : ℝ := v145 x*v53 x

theorem h244 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m244.Mem u ((D : ℝ)*v244 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h145 hu hx) (h53 hu hx) (by decide +kernel)

def m245 : Model dimension := ⟨-41773635494213740839324,![-48868512559, 4975117847, -1823394490, 271382240288, -75058996159, 19021561878, -265610027807, -86297832836, -33802295450, 0, 0, -219536381632, 0, 0, 571013682402, 0, 0, 113407272156, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],82⟩

def v245 (x : Fin dimension → ℝ) : ℝ := v243 x+v244 x

theorem h245 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m245.Mem u ((D : ℝ)*v245 x) := by simpa only [v245,mul_add,mul_neg] using (round_mem (b := m245) hu (add_mem (h243 hu hx) (h244 hu hx)) (by decide +kernel))

def m246 : Model dimension := ⟨10020276235285597833862,![13391273426, -1193385602, -44422703, -54935899628, 19687715954, -3945005855, 51027625885, 18270049696, 10896611233, 0, 0, 52660372065, 0, 0, -136969520706, 0, 0, -27203095461, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],27⟩

def v246 (x : Fin dimension → ℝ) : ℝ := v135 x*v245 x

theorem h246 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m246.Mem u ((D : ℝ)*v246 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h135 hu hx) (h245 hu hx) (by decide +kernel)

def m247 : Model dimension := ⟨52203495102499099049837,![8695878948, 0, -2510084471, 52935495434, 8769387612, 3218146337, -66083371978, -12661250779, 14527107381, 0, 0, 0, 0, 0, -128678428423, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],12⟩

def v247 (x : Fin dimension → ℝ) : ℝ := v135 x*v50 x

theorem h247 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m247.Mem u ((D : ℝ)*v247 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h135 hu hx) (h50 hu hx) (by decide +kernel)

def m248 : Model dimension := ⟨-332011260947338323320133,![-103764823744, -9435287252, 22734235866, 26105146735, -48462434605, -58623759369, 52023655849, 87648488315, -53208822846, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 829350642363, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],22⟩

def v248 (x : Fin dimension → ℝ) : ℝ := v140 x*v56 x

theorem h248 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m248.Mem u ((D : ℝ)*v248 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h140 hu hx) (h56 hu hx) (by decide +kernel)

def m249 : Model dimension := ⟨-279807765844839224270296,![-95068944796, -9435287252, 20224151395, 79040642169, -39693046993, -55405613032, -14059716129, 74987237536, -38681715465, 0, 0, 0, 0, 0, -128678428423, 0, 0, 0, 0, 0, 829350642363, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],34⟩

def v249 (x : Fin dimension → ℝ) : ℝ := v247 x+v248 x

theorem h249 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m249.Mem u ((D : ℝ)*v249 x) := by simpa only [v249,mul_add,mul_neg] using (round_mem (b := m249) hu (add_mem (h247 hu hx) (h248 hu hx)) (by decide +kernel))

def m250 : Model dimension := ⟨-64606217047025212582830,![-18032497132, 10377045135, -4574877405, -11083723157, -76519478154, 39308559690, 26531493736, -75366642142, -62434126223, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 77755331242, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],19⟩

def v250 (x : Fin dimension → ℝ) : ℝ := v145 x*v59 x

theorem h250 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m250.Mem u ((D : ℝ)*v250 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h145 hu hx) (h59 hu hx) (by decide +kernel)

def m251 : Model dimension := ⟨-344413982891864436853126,![-113101441928, 941757883, 15649273990, 67956919012, -116212525147, -16097053342, 12471777607, -379404606, -101115841688, 0, 0, 0, 0, 0, -128678428423, 0, 0, 0, 0, 0, 829350642363, 0, 0, 77755331242, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],53⟩

def v251 (x : Fin dimension → ℝ) : ℝ := v249 x+v250 x

theorem h251 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m251.Mem u ((D : ℝ)*v251 x) := by simpa only [v251,mul_add,mul_neg] using (round_mem (b := m251) hu (add_mem (h249 hu hx) (h250 hu hx)) (by decide +kernel))

def m252 : Model dimension := ⟨-366605488886812072935876,![-234965565554, -9415968108, 41760649315, 101160760701, -177212430134, -81866346691, 70719677268, 96377254958, -166383969998, 0, 0, 0, 0, 0, -136969520706, 0, 0, 0, 0, 0, 882787902945, 0, 0, 82765313371, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],81⟩

def v252 (x : Fin dimension → ℝ) : ℝ := v140 x*v251 x

theorem h252 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m252.Mem u ((D : ℝ)*v252 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h140 hu hx) (h251 hu hx) (by decide +kernel)

def m253 : Model dimension := ⟨-356585212651526475102014,![-221574292128, -10609353710, 41716226612, 46224861073, -157524714180, -85811352546, 121747303153, 114647304654, -155487358765, 0, 0, 52660372065, 0, 0, -273939041412, 0, 0, -27203095461, 0, 0, 882787902945, 0, 0, 82765313371, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],108⟩

def v253 (x : Fin dimension → ℝ) : ℝ := v246 x+v252 x

theorem h253 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m253.Mem u ((D : ℝ)*v253 x) := by simpa only [v253,mul_add,mul_neg] using (round_mem (b := m253) hu (add_mem (h246 hu hx) (h252 hu hx)) (by decide +kernel))

def m254 : Model dimension := ⟨91024763443072797827453,![15162592516, 0, -4376715482, 92301117772, 15290766095, 5611329443, -115226447769, -22076823685, 25330229523, 0, 0, 0, 0, 0, 0, 0, 0, -143450487396, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],18⟩

def v254 (x : Fin dimension → ℝ) : ℝ := v135 x*v53 x

theorem h254 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m254.Mem u ((D : ℝ)*v254 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h135 hu hx) (h53 hu hx) (by decide +kernel)

def m255 : Model dimension := ⟨-362640414662289522195086,![-113337477176, -10305724185, 24831545466, 28513434183, -52933256934, -64031998030, 56823012796, 95734355685, -58117515429, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 436447556482, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],22⟩

def v255 (x : Fin dimension → ℝ) : ℝ := v140 x*v59 x

theorem h255 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m255.Mem u ((D : ℝ)*v255 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h140 hu hx) (h59 hu hx) (by decide +kernel)

def m256 : Model dimension := ⟨-271615651219216724367633,![-98174884660, -10305724185, 20454829984, 120814551955, -37642490839, -58420668587, -58403434973, 73657532000, -32787285906, 0, 0, 0, 0, 0, 0, 0, 0, -143450487396, 0, 0, 0, 0, 0, 436447556482, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],40⟩

def v256 (x : Fin dimension → ℝ) : ℝ := v254 x+v255 x

theorem h256 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m256.Mem u ((D : ℝ)*v256 x) := by simpa only [v256,mul_add,mul_neg] using (round_mem (b := m256) hu (add_mem (h254 hu hx) (h255 hu hx)) (by decide +kernel))

def m257 : Model dimension := ⟨-169036687933292732250178,![-47180499488, 27150658565, -11969778755, -28999621678, -200206725308, 102847512841, 69417403340, -197190427649, -163353596498, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 163999484972, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],46⟩

def v257 (x : Fin dimension → ℝ) : ℝ := v145 x*v62 x

theorem h257 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m257.Mem u ((D : ℝ)*v257 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h145 hu hx) (h62 hu hx) (by decide +kernel)

def m258 : Model dimension := ⟨-440652339152509456617811,![-145355384148, 16844934380, 8485051229, 91814930277, -237849216147, 44426844254, 11013968367, -123532895649, -196140882404, 0, 0, 0, 0, 0, 0, 0, 0, -143450487396, 0, 0, 0, 0, 0, 436447556482, 0, 0, 163999484972, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],86⟩

def v258 (x : Fin dimension → ℝ) : ℝ := v256 x+v257 x

theorem h258 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m258.Mem u ((D : ℝ)*v258 x) := by simpa only [v258,mul_add,mul_neg] using (round_mem (b := m258) hu (add_mem (h256 hu hx) (h257 hu hx)) (by decide +kernel))

def m259 : Model dimension := ⟨-83562683296143475586396,![-50887840237, 16616204106, -4308162857, 3075376697, -144075787772, 59267142813, 36404868870, -120906426100, -117948255265, 0, 0, 0, 0, 0, 0, 0, 0, -27203095461, 0, 0, 0, 0, 0, 82765313371, 0, 0, 31099884888, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],43⟩

def v259 (x : Fin dimension → ℝ) : ℝ := v145 x*v258 x

theorem h259 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m259.Mem u ((D : ℝ)*v259 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h145 hu hx) (h258 hu hx) (by decide +kernel)

def m260 : Model dimension := ⟨-440147895947669950688410,![-272462132365, 6006850396, 37408063755, 49300237770, -301600501952, -26544209733, 158152172023, -6259121446, -273435614030, 0, 0, 52660372065, 0, 0, -273939041412, 0, 0, -54406190922, 0, 0, 882787902945, 0, 0, 165530626742, 0, 0, 31099884888, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],151⟩

def v260 (x : Fin dimension → ℝ) : ℝ := v253 x+v259 x

theorem h260 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m260.Mem u ((D : ℝ)*v260 x) := by simpa only [v260,mul_add,mul_neg] using (round_mem (b := m260) hu (add_mem (h253 hu hx) (h259 hu hx)) (by decide +kernel))

def m261 : Model dimension := ⟨-3560392784394621935404812,![-2286135347902, -171539641395, 464623193955, 1013899370936, -1590269139358, -1362426409298, 654890064312, 1959213995913, -1577099563858, 56994775013, 0, 0, -310858590853, 0, 0, -61693244117, 0, 0, 940264635025, 0, 0, 225862006383, 0, 0, 39076027325, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],612⟩

def v261 (x : Fin dimension → ℝ) : ℝ := v220 x*v12 x

theorem h261 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m261.Mem u ((D : ℝ)*v261 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h220 hu hx) (h12 hu hx) (by decide +kernel)

def m262 : Model dimension := ⟨91650915545804444561642,![60891357359, 3844435848, -11530966581, 62225548477, 37910634850, 17021179481, -117358259238, -32781340879, 60786931536, 0, -5064786908, 0, 0, 25017685272, 0, 0, 5150611334, 0, 0, -75393346837, 0, 0, -16109084907, 0, 0, -3109515225, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],28⟩

def v262 (x : Fin dimension → ℝ) : ℝ := v240 x*v24 x

theorem h262 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m262.Mem u ((D : ℝ)*v262 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h240 hu hx) (h24 hu hx) (by decide +kernel)

def m263 : Model dimension := ⟨-3468741868848817490843170,![-2225243990543, -167695205547, 453092227374, 1076124919413, -1552358504508, -1345405229817, 537531805074, 1926432655034, -1516312632322, 56994775013, -5064786908, 0, -310858590853, 25017685272, 0, -61693244117, 5150611334, 0, 940264635025, -75393346837, 0, 225862006383, -16109084907, 0, 39076027325, -3109515225, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],640⟩

def v263 (x : Fin dimension → ℝ) : ℝ := v261 x+v262 x

theorem h263 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m263.Mem u ((D : ℝ)*v263 x) := by simpa only [v263,mul_add,mul_neg] using (round_mem (b := m263) hu (add_mem (h261 hu hx) (h262 hu hx)) (by decide +kernel))

def m264 : Model dimension := ⟨89106186683669971894228,![55158872402, -1216062914, -7573113363, 28929311299, 65952640159, 5373769430, 17671439442, -13277217128, 55355949884, 0, 0, -10660882370, 0, 0, 55457866751, 0, 0, 11014316437, 0, 0, -178716891313, 0, 0, -33511015420, 0, 0, -6296047702, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],36⟩

def v264 (x : Fin dimension → ℝ) : ℝ := v260 x*v36 x

theorem h264 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m264.Mem u ((D : ℝ)*v264 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h260 hu hx) (h36 hu hx) (by decide +kernel)

def m265 : Model dimension := ⟨-3379635682165147518948942,![-2170085118141, -168911268461, 445519114011, 1105054230712, -1486405864349, -1340031460387, 555203244516, 1913155437906, -1460956682438, 56994775013, -5064786908, -10660882370, -310858590853, 25017685272, 55457866751, -61693244117, 5150611334, 11014316437, 940264635025, -75393346837, -178716891313, 225862006383, -16109084907, -33511015420, 39076027325, -3109515225, -6296047702, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],676⟩

def v265 (x : Fin dimension → ℝ) : ℝ := v263 x+v264 x

theorem h265 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m265.Mem u ((D : ℝ)*v265 x) := by simpa only [v265,mul_add,mul_neg] using (round_mem (b := m265) hu (add_mem (h263 hu hx) (h264 hu hx)) (by decide +kernel))

def m266 : Model dimension := ⟨1987151961197274926707237,![1275954259895, 529145020586, 98841648244, -565884790084, 709714237858, 629503395438, -365511940528, -1192678341597, 814904833913, -31810332680, 0, 0, 173498626662, 0, 0, 34432675961, 0, 0, -524787243060, 0, 0, -126059723217, 0, 0, -21809392681, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],351⟩

def v266 (x : Fin dimension → ℝ) : ℝ := v220 x*v16 x

theorem h266 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m266.Mem u ((D : ℝ)*v266 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h220 hu hx) (h16 hu hx) (by decide +kernel)

def m267 : Model dimension := ⟨-788787656194196014335763,![-643176644144, -33086887607, 113890116717, 356195147820, -326275418309, -229055642123, 104803571285, 282130482657, -438374251755, 0, 43589759799, 0, 0, -215313084560, 0, 0, -44328402150, 0, 0, 648867946272, 0, 0, 138641793719, 0, 0, 26761840965, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],187⟩

def v267 (x : Fin dimension → ℝ) : ℝ := v240 x*v28 x

theorem h267 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m267.Mem u ((D : ℝ)*v267 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h240 hu hx) (h28 hu hx) (by decide +kernel)

def m268 : Model dimension := ⟨1198364305003078912371474,![632777615751, 496058132979, 212731764961, -209689642264, 383438819549, 400447753315, -260708369243, -910547858940, 376530582158, -31810332680, 43589759799, 0, 173498626662, -215313084560, 0, 34432675961, -44328402150, 0, -524787243060, 648867946272, 0, -126059723217, 138641793719, 0, -21809392681, 26761840965, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],538⟩

def v268 (x : Fin dimension → ℝ) : ℝ := v266 x+v267 x

theorem h268 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m268.Mem u ((D : ℝ)*v268 x) := by simpa only [v268,mul_add,mul_neg] using (round_mem (b := m268) hu (add_mem (h266 hu hx) (h267 hu hx)) (by decide +kernel))

def m269 : Model dimension := ⟨-326738716455959144879142,![-246992275059, -2198046000, 27769444882, 36597463167, -223889655722, -19704788089, 100381752916, 72178838555, -202981775862, 0, 0, 39091820125, 0, 0, -203355489376, 0, 0, -40387808627, 0, 0, 655327422820, 0, 0, 122879752496, 0, 0, 23086641022, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],118⟩

def v269 (x : Fin dimension → ℝ) : ℝ := v260 x*v40 x

theorem h269 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m269.Mem u ((D : ℝ)*v269 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h260 hu hx) (h40 hu hx) (by decide +kernel)

def m270 : Model dimension := ⟨871625588547119767492332,![385785340692, 493860086979, 240501209843, -173092179097, 159549163827, 380742965226, -160326616327, -838369020385, 173548806296, -31810332680, 43589759799, 39091820125, 173498626662, -215313084560, -203355489376, 34432675961, -44328402150, -40387808627, -524787243060, 648867946272, 655327422820, -126059723217, 138641793719, 122879752496, -21809392681, 26761840965, 23086641022, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],656⟩

def v270 (x : Fin dimension → ℝ) : ℝ := v268 x+v269 x

theorem h270 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m270.Mem u ((D : ℝ)*v270 x) := by simpa only [v270,mul_add,mul_neg] using (round_mem (b := m270) hu (add_mem (h268 hu hx) (h269 hu hx)) (by decide +kernel))

def m271 : Model dimension := ⟨853206746545100193790451,![547845763224, -381326551890, 286787551165, -242969199183, 554445861964, 180977746027, -156936791796, -372825668016, 305327262663, -13658135353, 0, 0, 74493648032, 0, 0, 14784068861, 0, 0, -225323490615, 0, 0, -54125204522, 0, 0, -9364115748, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],155⟩

def v271 (x : Fin dimension → ℝ) : ℝ := v220 x*v20 x

theorem h271 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m271.Mem u ((D : ℝ)*v271 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h220 hu hx) (h20 hu hx) (by decide +kernel)

def m272 : Model dimension := ⟨697001164066095795083580,![579180143266, 29236764795, -121206182363, -395941700441, 288308703340, 318325764620, -10184388817, -249300649277, 268321529787, 0, -38517480697, 0, 0, 190258391341, 0, 0, 39170171664, 0, 0, -573363072210, 0, 0, -122508879103, 0, 0, -23647725923, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],166⟩

def v272 (x : Fin dimension → ℝ) : ℝ := v240 x*v32 x

theorem h272 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m272.Mem u ((D : ℝ)*v272 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h240 hu hx) (h32 hu hx) (by decide +kernel)

def m273 : Model dimension := ⟨1550207910611195988874031,![1127025906490, -352089787095, 165581368802, -638910899624, 842754565304, 499303510647, -167121180613, -622126317293, 573648792450, -13658135353, -38517480697, 0, 74493648032, 190258391341, 0, 14784068861, 39170171664, 0, -225323490615, -573363072210, 0, -54125204522, -122508879103, 0, -9364115748, -23647725923, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],321⟩

def v273 (x : Fin dimension → ℝ) : ℝ := v271 x+v272 x

theorem h273 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m273.Mem u ((D : ℝ)*v273 x) := by simpa only [v273,mul_add,mul_neg] using (round_mem (b := m273) hu (add_mem (h271 hu hx) (h272 hu hx)) (by decide +kernel))

def m274 : Model dimension := ⟨-329271663322442707405326,![-253552189004, 19723182251, 27984719427, 51697013843, -284773661975, -19857543728, 118312569978, -4682406410, -204555333042, 0, 0, 39394868090, 0, 0, -204931943661, 0, 0, -40700903366, 0, 0, 660407658062, 0, 0, 123832342038, 0, 0, 23265613491, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],120⟩

def v274 (x : Fin dimension → ℝ) : ℝ := v260 x*v44 x

theorem h274 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m274.Mem u ((D : ℝ)*v274 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h260 hu hx) (h44 hu hx) (by decide +kernel)

def m275 : Model dimension := ⟨1220936247288753281468705,![873473717486, -332366604844, 193566088229, -587213885781, 557980903329, 479445966919, -48808610635, -626808723703, 369093459408, -13658135353, -38517480697, 39394868090, 74493648032, 190258391341, -204931943661, 14784068861, 39170171664, -40700903366, -225323490615, -573363072210, 660407658062, -54125204522, -122508879103, 123832342038, -9364115748, -23647725923, 23265613491, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],441⟩

def v275 (x : Fin dimension → ℝ) : ℝ := v273 x+v274 x

theorem h275 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m275.Mem u ((D : ℝ)*v275 x) := by simpa only [v275,mul_add,mul_neg] using (round_mem (b := m275) hu (add_mem (h273 hu hx) (h274 hu hx)) (by decide +kernel))

def m276 : Model dimension := ⟨3379635682165147518948942,![2170085118141, 168911268461, -445519114011, -1105054230712, 1486405864349, 1340031460387, -555203244516, -1913155437906, 1460956682438, -56994775013, 5064786908, 10660882370, 310858590853, -25017685272, -55457866751, 61693244117, -5150611334, -11014316437, -940264635025, 75393346837, 178716891313, -225862006383, 16109084907, 33511015420, -39076027325, 3109515225, 6296047702, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],676⟩

def v276 (x : Fin dimension → ℝ) : ℝ := -(v265 x)

theorem h276 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m276.Mem u ((D : ℝ)*v276 x) := by simpa only [v276,mul_add,mul_neg] using (round_mem (b := m276) hu (neg_mem (h265 hu hx)) (by decide +kernel))

def m277 : Model dimension := ⟨-871625588547119767492332,![-385785340692, -493860086979, -240501209843, 173092179097, -159549163827, -380742965226, 160326616327, 838369020385, -173548806296, 31810332680, -43589759799, -39091820125, -173498626662, 215313084560, 203355489376, -34432675961, 44328402150, 40387808627, 524787243060, -648867946272, -655327422820, 126059723217, -138641793719, -122879752496, 21809392681, -26761840965, -23086641022, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],656⟩

def v277 (x : Fin dimension → ℝ) : ℝ := -(v270 x)

theorem h277 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m277.Mem u ((D : ℝ)*v277 x) := by simpa only [v277,mul_add,mul_neg] using (round_mem (b := m277) hu (neg_mem (h270 hu hx)) (by decide +kernel))

def m278 : Model dimension := ⟨-1220936247288753281468705,![-873473717486, 332366604844, -193566088229, 587213885781, -557980903329, -479445966919, 48808610635, 626808723703, -369093459408, 13658135353, 38517480697, -39394868090, -74493648032, -190258391341, 204931943661, -14784068861, -39170171664, 40700903366, 225323490615, 573363072210, -660407658062, 54125204522, 122508879103, -123832342038, 9364115748, 23647725923, -23265613491, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],441⟩

def v278 (x : Fin dimension → ℝ) : ℝ := -(v275 x)

theorem h278 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m278.Mem u ((D : ℝ)*v278 x) := by simpa only [v278,mul_add,mul_neg] using (round_mem (b := m278) hu (neg_mem (h275 hu hx)) (by decide +kernel))

def m279 : Model dimension := ⟨-35802162047218286337579,![0, 0, 0, -40474836519, -6014214867, 3747483184, 45321248846, 0, -9962969941, 122647861952, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v279 (x : Fin dimension → ℝ) : ℝ := v112 x*v45 x

theorem h279 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m279.Mem u ((D : ℝ)*v279 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h45 hu hx) (by decide +kernel)

def m280 : Model dimension := ⟨107956888386467294790865,![8199798097, 11703228793, 8662988559, 60662404922, 74058800518, -60123962881, -74347029531, 84998479326, 80179098764, 0, 0, 0, -79424359791, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v280 (x : Fin dimension → ℝ) : ℝ := v113 x*v48 x

theorem h280 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m280.Mem u ((D : ℝ)*v280 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h48 hu hx) (by decide +kernel)

def m281 : Model dimension := ⟨72154726339249008453286,![8199798097, 11703228793, 8662988559, 20187568403, 68044585651, -56376479697, -29025780685, 84998479326, 70216128823, 122647861952, 0, 0, -79424359791, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],15⟩

def v281 (x : Fin dimension → ℝ) : ℝ := v279 x+v280 x

theorem h281 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m281.Mem u ((D : ℝ)*v281 x) := by simpa only [v281,mul_add,mul_neg] using (round_mem (b := m281) hu (add_mem (h279 hu hx) (h280 hu hx)) (by decide +kernel))

def m282 : Model dimension := ⟨825276133156047570030520,![137471664268, 0, -39681496465, -96137815806, 138633750177, 137258412282, 0, 0, 0, 0, 0, 0, 0, 0, 0, -638543326263, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v282 (x : Fin dimension → ℝ) : ℝ := v111 x*v51 x

theorem h282 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m282.Mem u ((D : ℝ)*v282 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h51 hu hx) (by decide +kernel)

def m283 : Model dimension := ⟨897430859495296578483806,![145671462365, 11703228793, -31018507906, -75950247403, 206678335828, 80881932585, -29025780685, 84998479326, 70216128823, 122647861952, 0, 0, -79424359791, 0, 0, -638543326263, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],25⟩

def v283 (x : Fin dimension → ℝ) : ℝ := v281 x+v282 x

theorem h283 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m283.Mem u ((D : ℝ)*v283 x) := by simpa only [v283,mul_add,mul_neg] using (round_mem (b := m283) hu (add_mem (h281 hu hx) (h282 hu hx)) (by decide +kernel))

def m284 : Model dimension := ⟨118822721231157569399019,![19287368359, 1549544990, -4106949832, 124274664206, 47325271116, -1728382456, -154258439113, 11254071004, 42362642392, 16238969895, 0, 0, -10516039718, 0, 0, -84545182337, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14⟩

def v284 (x : Fin dimension → ℝ) : ℝ := v112 x*v283 x

theorem h284 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m284.Mem u ((D : ℝ)*v284 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h283 hu hx) (by decide +kernel)

def m285 : Model dimension := ⟨-102450406414356615955800,![0, 0, 0, -115821593272, -17210099114, 10723686875, 129689943232, 0, -28509739669, 0, 0, 0, 75373216673, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v285 (x : Fin dimension → ℝ) : ℝ := v112 x*v48 x

theorem h285 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m285.Mem u ((D : ℝ)*v285 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h48 hu hx) (by decide +kernel)

def m286 : Model dimension := ⟨444069599224404776924859,![33729029328, 48140032541, 35634315838, 249528587237, 304633287941, -247313761070, -305818888454, 349632535849, 329808507695, 0, 0, 0, 0, 0, 0, 0, 0, 0, -108275495467, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],33⟩

def v286 (x : Fin dimension → ℝ) : ℝ := v113 x*v54 x

theorem h286 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m286.Mem u ((D : ℝ)*v286 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h54 hu hx) (by decide +kernel)

def m287 : Model dimension := ⟨341619192810048160969059,![33729029328, 48140032541, 35634315838, 133706993965, 287423188827, -236590074195, -176128945222, 349632535849, 301298768026, 0, 0, 0, 75373216673, 0, 0, 0, 0, 0, -108275495467, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],42⟩

def v287 (x : Fin dimension → ℝ) : ℝ := v285 x+v286 x

theorem h287 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m287.Mem u ((D : ℝ)*v287 x) := by simpa only [v287,mul_add,mul_neg] using (round_mem (b := m287) hu (add_mem (h285 hu hx) (h286 hu hx)) (by decide +kernel))

def m288 : Model dimension := ⟨154293276852724636090674,![25701644216, 0, -7418835798, -17973885387, 25918907306, 25661774715, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -526811415680, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v288 (x : Fin dimension → ℝ) : ℝ := v111 x*v57 x

theorem h288 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m288.Mem u ((D : ℝ)*v288 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h57 hu hx) (by decide +kernel)

def m289 : Model dimension := ⟨495912469662772797059733,![59430673544, 48140032541, 28215480040, 115733108578, 313342096133, -210928299480, -176128945222, 349632535849, 301298768026, 0, 0, 0, 75373216673, 0, 0, 0, 0, 0, -108275495467, 0, 0, -526811415680, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],45⟩

def v289 (x : Fin dimension → ℝ) : ℝ := v287 x+v288 x

theorem h289 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m289.Mem u ((D : ℝ)*v289 x) := by simpa only [v289,mul_add,mul_neg] using (round_mem (b := m289) hu (add_mem (h287 hu hx) (h288 hu hx)) (by decide +kernel))

def m290 : Model dimension := ⟨-69189500695976017287544,![-13546988111, -14217069085, -9488715819, -55025531486, -91181596284, 67962037612, 72222400553, -103256056428, -93423811405, 0, 0, 0, -10516039718, 0, 0, 0, 0, 0, 15106551916, 0, 0, 73500508742, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],16⟩

def v290 (x : Fin dimension → ℝ) : ℝ := v113 x*v289 x

theorem h290 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m290.Mem u ((D : ℝ)*v290 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h289 hu hx) (by decide +kernel)

def m291 : Model dimension := ⟨49633220535181552111475,![5740380248, -12667524095, -13595665651, 69249132720, -43856325168, 66233655156, -82036038560, -92001985424, -51061169013, 16238969895, 0, 0, -21032079436, 0, 0, -84545182337, 0, 0, 15106551916, 0, 0, 73500508742, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],30⟩

def v291 (x : Fin dimension → ℝ) : ℝ := v284 x+v290 x

theorem h291 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m291.Mem u ((D : ℝ)*v291 x) := by simpa only [v291,mul_add,mul_neg] using (round_mem (b := m291) hu (add_mem (h284 hu hx) (h290 hu hx)) (by decide +kernel))

def m292 : Model dimension := ⟨-108518202093964339772033,![0, 0, 0, -122681319728, -18229395852, 11358815062, 137371045775, 0, -30198276408, 0, 0, 0, 0, 0, 0, 83964107214, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v292 (x : Fin dimension → ℝ) : ℝ := v112 x*v51 x

theorem h292 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m292.Mem u ((D : ℝ)*v292 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h51 hu hx) (by decide +kernel)

def m293 : Model dimension := ⟨21378979942886765841939,![1623827082, 2317620463, 1715553879, 12013131885, 14666054520, -11906502825, -14723133252, 16832467218, 15878072904, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -72995343149, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v293 (x : Fin dimension → ℝ) : ℝ := v113 x*v57 x

theorem h293 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m293.Mem u ((D : ℝ)*v293 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h57 hu hx) (by decide +kernel)

def m294 : Model dimension := ⟨-87139222151077573930094,![1623827082, 2317620463, 1715553879, -110668187843, -3563341332, -547687763, 122647912523, 16832467218, -14320203504, 0, 0, 0, 0, 0, 0, 83964107214, 0, 0, 0, 0, 0, -72995343149, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14⟩

def v294 (x : Fin dimension → ℝ) : ℝ := v292 x+v293 x

theorem h294 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m294.Mem u ((D : ℝ)*v294 x) := by simpa only [v294,mul_add,mul_neg] using (round_mem (b := m294) hu (add_mem (h292 hu hx) (h293 hu hx)) (by decide +kernel))

def m295 : Model dimension := ⟨3235608906231547110519033,![538976620541, 0, -155576779960, -376921566672, 543532738628, 538140536716, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1023185286596, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],30⟩

def v295 (x : Fin dimension → ℝ) : ℝ := v111 x*v60 x

theorem h295 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m295.Mem u ((D : ℝ)*v295 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h60 hu hx) (by decide +kernel)

def m296 : Model dimension := ⟨3148469684080469536588939,![540600447623, 2317620463, -153861226081, -487589754515, 539969397296, 537592848953, 122647912523, 16832467218, -14320203504, 0, 0, 0, 0, 0, 0, 83964107214, 0, 0, 0, 0, 0, -72995343149, 0, 0, -1023185286596, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],44⟩

def v296 (x : Fin dimension → ℝ) : ℝ := v294 x+v295 x

theorem h296 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m296.Mem u ((D : ℝ)*v296 x) := by simpa only [v296,mul_add,mul_neg] using (round_mem (b := m296) hu (add_mem (h294 hu hx) (h295 hu hx)) (by decide +kernel))

def m297 : Model dimension := ⟨-3170258725490219291015016,![-1072432494646, -2333659597, 307360592959, 860272941565, -1076261174466, -1068584884547, -123496699621, -16948956612, 14419306731, 0, 0, 0, 0, 0, 0, -84545182337, 0, 0, 0, 0, 0, 73500508742, 0, 0, 1030266258883, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],76⟩

def v297 (x : Fin dimension → ℝ) : ℝ := v111 x*v296 x

theorem h297 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m297.Mem u ((D : ℝ)*v297 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h296 hu hx) (by decide +kernel)

def m298 : Model dimension := ⟨-3120625504955037738903541,![-1066692114398, -15001183692, 293764927308, 929522074285, -1120117499634, -1002351229391, -205532738181, -108950942036, -36641862282, 16238969895, 0, 0, -21032079436, 0, 0, -169090364674, 0, 0, 15106551916, 0, 0, 147001017484, 0, 0, 1030266258883, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],106⟩

def v298 (x : Fin dimension → ℝ) : ℝ := v291 x+v297 x

theorem h298 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m298.Mem u ((D : ℝ)*v298 x) := by simpa only [v298,mul_add,mul_neg] using (round_mem (b := m298) hu (add_mem (h291 hu hx) (h297 hu hx)) (by decide +kernel))

def m299 : Model dimension := ⟨292977172220486115206323,![0, 0, 0, 331214721996, 49215677601, -30666500665, -370874007857, 0, 81529231568, 0, 131701905458, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],21⟩

def v299 (x : Fin dimension → ℝ) : ℝ := v112 x*v46 x

theorem h299 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m299.Mem u ((D : ℝ)*v299 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h46 hu hx) (by decide +kernel)

def m300 : Model dimension := ⟨11038345929087147934534,![838410678, 1196628486, 885770847, 6202592724, 7572343659, -6147538252, -7601814419, 8690900898, 8198130213, 0, 0, 0, 0, -77240293584, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v300 (x : Fin dimension → ℝ) : ℝ := v113 x*v49 x

theorem h300 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m300.Mem u ((D : ℝ)*v300 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h49 hu hx) (by decide +kernel)

def m301 : Model dimension := ⟨304015518149573263140857,![838410678, 1196628486, 885770847, 337417314720, 56788021260, -36814038917, -378475822276, 8690900898, 89727361781, 0, 131701905458, 0, 0, -77240293584, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],25⟩

def v301 (x : Fin dimension → ℝ) : ℝ := v299 x+v300 x

theorem h301 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m301.Mem u ((D : ℝ)*v301 x) := by simpa only [v301,mul_add,mul_neg] using (round_mem (b := m301) hu (add_mem (h299 hu hx) (h300 hu hx)) (by decide +kernel))

def m302 : Model dimension := ⟨146376569722899339624158,![24382906328, 0, -7038179223, -17051654753, 24589021763, 24345082510, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -644195198648, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v302 (x : Fin dimension → ℝ) : ℝ := v111 x*v52 x

theorem h302 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m302.Mem u ((D : ℝ)*v302 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h52 hu hx) (by decide +kernel)

def m303 : Model dimension := ⟨450392087872472602765015,![25221317006, 1196628486, -6152408376, 320365659967, 81377043023, -12468956407, -378475822276, 8690900898, 89727361781, 0, 131701905458, 0, 0, -77240293584, 0, 0, -644195198648, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],29⟩

def v303 (x : Fin dimension → ℝ) : ℝ := v301 x+v302 x

theorem h303 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m303.Mem u ((D : ℝ)*v303 x) := by simpa only [v303,mul_add,mul_neg] using (round_mem (b := m303) hu (add_mem (h301 hu hx) (h302 hu hx)) (by decide +kernel))

def m304 : Model dimension := ⟨59633355523440540630410,![3339383183, 158437446, -814598582, 109833768307, 20792071599, -7892871167, -125600096872, 1150703125, 28474867569, 0, 17437754265, 0, 0, -10226862354, 0, 0, -85293508349, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],13⟩

def v304 (x : Fin dimension → ℝ) : ℝ := v112 x*v303 x

theorem h304 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m304.Mem u ((D : ℝ)*v304 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h303 hu hx) (by decide +kernel)

def m305 : Model dimension := ⟨-10475320690319160838970,![0, 0, 0, -11842494089, -1759693433, 1096472556, 13260501283, 0, -2915055941, 0, 0, 0, 0, 73300551614, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v305 (x : Fin dimension → ℝ) : ℝ := v112 x*v49 x

theorem h305 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m305.Mem u ((D : ℝ)*v305 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h49 hu hx) (by decide +kernel)

def m306 : Model dimension := ⟨138226512919542468875365,![10498908541, 14984652950, 11091971230, 77671307714, 94823868116, -76981893941, -95192912574, 108830882182, 102660213691, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -104910520800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14⟩

def v306 (x : Fin dimension → ℝ) : ℝ := v113 x*v55 x

theorem h306 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m306.Mem u ((D : ℝ)*v306 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h55 hu hx) (by decide +kernel)

def m307 : Model dimension := ⟨127751192229223308036395,![10498908541, 14984652950, 11091971230, 65828813625, 93064174683, -75885421385, -81932411291, 108830882182, 99745157750, 0, 0, 0, 0, 73300551614, 0, 0, 0, 0, 0, -104910520800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],17⟩

def v307 (x : Fin dimension → ℝ) : ℝ := v305 x+v306 x

theorem h307 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m307.Mem u ((D : ℝ)*v307 x) := by simpa only [v307,mul_add,mul_neg] using (round_mem (b := m307) hu (add_mem (h305 hu hx) (h306 hu hx)) (by decide +kernel))

def m308 : Model dimension := ⟨117381332571365552477575,![19552979293, 0, -5644010224, -13673950423, 19718266022, 19522647867, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -454034452164, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v308 (x : Fin dimension → ℝ) : ℝ := v111 x*v58 x

theorem h308 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m308.Mem u ((D : ℝ)*v308 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h58 hu hx) (by decide +kernel)

def m309 : Model dimension := ⟨245132524800588860513970,![30051887834, 14984652950, 5447961006, 52154863202, 112782440705, -56362773518, -81932411291, 108830882182, 99745157750, 0, 0, 0, 0, 73300551614, 0, 0, 0, 0, 0, -104910520800, 0, 0, -454034452164, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],20⟩

def v309 (x : Fin dimension → ℝ) : ℝ := v307 x+v308 x

theorem h309 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m309.Mem u ((D : ℝ)*v309 x) := by simpa only [v309,mul_add,mul_neg] using (round_mem (b := m309) hu (add_mem (h307 hu hx) (h308 hu hx)) (by decide +kernel))

def m310 : Model dimension := ⟨-34200787503549037980557,![-6790526317, -5798240311, -3504535652, -26494500049, -39197218089, 26911007275, 34984345939, -42111593126, -39317174865, 0, 0, 0, 0, -10226862354, 0, 0, 0, 0, 0, 14637072056, 0, 0, 63346697181, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v310 (x : Fin dimension → ℝ) : ℝ := v113 x*v309 x

theorem h310 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m310.Mem u ((D : ℝ)*v310 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h309 hu hx) (by decide +kernel)

def m311 : Model dimension := ⟨25432568019891502649853,![-3451143134, -5639802865, -4319134234, 83339268258, -18405146490, 19018136108, -90615750933, -40960890001, -10842307296, 0, 17437754265, 0, 0, -20453724708, 0, 0, -85293508349, 0, 0, 14637072056, 0, 0, 63346697181, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],23⟩

def v311 (x : Fin dimension → ℝ) : ℝ := v304 x+v310 x

theorem h311 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m311.Mem u ((D : ℝ)*v311 x) := by simpa only [v311,mul_add,mul_neg] using (round_mem (b := m311) hu (add_mem (h304 hu hx) (h310 hu hx)) (by decide +kernel))

def m312 : Model dimension := ⟨-19247523994501998940835,![0, 0, 0, -21759590553, -3233289230, 2014676444, 24365059950, 0, -5356171025, 0, 0, 0, 0, 0, 0, 0, 84707290016, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v312 (x : Fin dimension → ℝ) : ℝ := v112 x*v52 x

theorem h312 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m312.Mem u ((D : ℝ)*v312 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h52 hu hx) (by decide +kernel)

def m313 : Model dimension := ⟨16264436182192798612255,![1235355102, 1763170657, 1305137881, 9139202030, 11157459730, -9058082091, -11200883382, 12805596412, 12079524100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -62911318265, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v313 (x : Fin dimension → ℝ) : ℝ := v113 x*v58 x

theorem h313 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m313.Mem u ((D : ℝ)*v313 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h58 hu hx) (by decide +kernel)

def m314 : Model dimension := ⟨-2983087812309200328580,![1235355102, 1763170657, 1305137881, -12620388523, 7924170500, -7043405647, 13164176568, 12805596412, 6723353075, 0, 0, 0, 0, 0, 0, 0, 84707290016, 0, 0, 0, 0, 0, -62911318265, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],8⟩

def v314 (x : Fin dimension → ℝ) : ℝ := v312 x+v313 x

theorem h314 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m314.Mem u ((D : ℝ)*v314 x) := by simpa only [v314,mul_add,mul_neg] using (round_mem (b := m314) hu (add_mem (h312 hu hx) (h313 hu hx)) (by decide +kernel))

def m315 : Model dimension := ⟨1317215329579865099199540,![219417206293, 0, -63335256339, -153444646760, 221272000479, 219076836841, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -983880858909, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],13⟩

def v315 (x : Fin dimension → ℝ) : ℝ := v111 x*v61 x

theorem h315 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m315.Mem u ((D : ℝ)*v315 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h61 hu hx) (by decide +kernel)

def m316 : Model dimension := ⟨1314232241767555898870960,![220652561395, 1763170657, -62030118458, -166065035283, 229196170979, 212033431194, 13164176568, 12805596412, 6723353075, 0, 0, 0, 0, 0, 0, 0, 84707290016, 0, 0, 0, 0, 0, -62911318265, 0, 0, -983880858909, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],21⟩

def v316 (x : Fin dimension → ℝ) : ℝ := v314 x+v315 x

theorem h316 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m316.Mem u ((D : ℝ)*v316 x) := by simpa only [v316,mul_add,mul_neg] using (round_mem (b := m316) hu (add_mem (h314 hu hx) (h315 hu hx)) (by decide +kernel))

def m317 : Model dimension := ⟨-1323327409773362761300560,![-442614927061, -1775372711, 126088540612, 321370944707, -453081063563, -433594199195, -13255279490, -12894217774, -6769882162, 0, 0, 0, 0, 0, 0, 0, -85293508349, 0, 0, 0, 0, 0, 63346697181, 0, 0, 990689824193, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],37⟩

def v317 (x : Fin dimension → ℝ) : ℝ := v111 x*v316 x

theorem h317 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m317.Mem u ((D : ℝ)*v317 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h316 hu hx) (by decide +kernel)

def m318 : Model dimension := ⟨-1297894841753471258650707,![-446066070195, -7415175576, 121769406378, 404710212965, -471486210053, -414576063087, -103871030423, -53855107775, -17612189458, 0, 17437754265, 0, 0, -20453724708, 0, 0, -170587016698, 0, 0, 14637072056, 0, 0, 126693394362, 0, 0, 990689824193, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],60⟩

def v318 (x : Fin dimension → ℝ) : ℝ := v311 x+v317 x

theorem h318 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m318.Mem u ((D : ℝ)*v318 x) := by simpa only [v318,mul_add,mul_neg] using (round_mem (b := m318) hu (add_mem (h311 hu hx) (h317 hu hx)) (by decide +kernel))

def m319 : Model dimension := ⟨-144530715372038982119780,![0, 0, 0, -163393961205, -24278946504, 15128316126, 182958574084, 0, -40219782562, 0, 0, 121179058951, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v319 (x : Fin dimension → ℝ) : ℝ := v112 x*v47 x

theorem h319 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m319.Mem u ((D : ℝ)*v319 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h47 hu hx) (by decide +kernel)

def m320 : Model dimension := ⟨30363884249987303906558,![2306269882, 3291642523, 2436546531, 17061868575, 20829730092, -16910426716, -20910797196, 23906617042, 22551121198, 0, 0, 0, 0, 0, -74845120972, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],6⟩

def v320 (x : Fin dimension → ℝ) : ℝ := v113 x*v50 x

theorem h320 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m320.Mem u ((D : ℝ)*v320 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h50 hu hx) (by decide +kernel)

def m321 : Model dimension := ⟨-114166831122051678213222,![2306269882, 3291642523, 2436546531, -146332092630, -3449216412, -1782110590, 162047776888, 23906617042, -17668661364, 0, 0, 121179058951, 0, 0, -74845120972, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],17⟩

def v321 (x : Fin dimension → ℝ) : ℝ := v319 x+v320 x

theorem h321 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m321.Mem u ((D : ℝ)*v321 x) := by simpa only [v321,mul_add,mul_neg] using (round_mem (b := m321) hu (add_mem (h319 hu hx) (h320 hu hx)) (by decide +kernel))

def m322 : Model dimension := ⟨382100255654167298349380,![63648948457, 0, -18372408137, -44511506539, 64186990580, 63550213458, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -602170945954, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v322 (x : Fin dimension → ℝ) : ℝ := v111 x*v53 x

theorem h322 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m322.Mem u ((D : ℝ)*v322 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h53 hu hx) (by decide +kernel)

def m323 : Model dimension := ⟨267933424532115620136158,![65955218339, 3291642523, -15935861606, -190843599169, 60737774168, 61768102868, 162047776888, 23906617042, -17668661364, 0, 0, 121179058951, 0, 0, -74845120972, 0, 0, -602170945954, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],22⟩

def v323 (x : Fin dimension → ℝ) : ℝ := v321 x+v322 x

theorem h323 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m323.Mem u ((D : ℝ)*v323 x) := by simpa only [v323,mul_add,mul_neg] using (round_mem (b := m323) hu (add_mem (h321 hu hx) (h322 hu hx)) (by decide +kernel))

def m324 : Model dimension := ⟨35475243886301665640647,![8732682233, 435824017, -2109959136, 14836947035, 14001173531, 4465030716, -23451764739, 3165312695, 7532608288, 0, 0, 16044495672, 0, 0, -9909733826, 0, 0, -79729362644, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v324 (x : Fin dimension → ℝ) : ℝ := v112 x*v323 x

theorem h324 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m324.Mem u ((D : ℝ)*v324 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h323 hu hx) (by decide +kernel)

def m325 : Model dimension := ⟨-28815134710011036486697,![0, 0, 0, -32575906034, -4840501289, 3016137200, 36476509128, 0, -8018630846, 0, 0, 0, 0, 0, 71027547906, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v325 (x : Fin dimension → ℝ) : ℝ := v112 x*v50 x

theorem h325 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m325.Mem u ((D : ℝ)*v325 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h50 hu hx) (by decide +kernel)

def m326 : Model dimension := ⟨43518086791065853382632,![3305389129, 4717643626, 3492104058, 24453389143, 29853558738, -24236339839, -29969745628, 34263410660, 32320688665, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -108706412944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],7⟩

def v326 (x : Fin dimension → ℝ) : ℝ := v113 x*v56 x

theorem h326 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m326.Mem u ((D : ℝ)*v326 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h56 hu hx) (by decide +kernel)

def m327 : Model dimension := ⟨14702952081054816895935,![3305389129, 4717643626, 3492104058, -8122516891, 25013057449, -21220202639, 6506763500, 34263410660, 24302057819, 0, 0, 0, 0, 0, 71027547906, 0, 0, 0, 0, 0, -108706412944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],12⟩

def v327 (x : Fin dimension → ℝ) : ℝ := v325 x+v326 x

theorem h327 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m327.Mem u ((D : ℝ)*v327 x) := by simpa only [v327,mul_add,mul_neg] using (round_mem (b := m327) hu (add_mem (h325 hu hx) (h326 hu hx)) (by decide +kernel))

def m328 : Model dimension := ⟨343046667944720884460372,![57143535926, 0, -16494606586, -39962087901, 57626586002, 57054892404, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -412865951864, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v328 (x : Fin dimension → ℝ) : ℝ := v111 x*v59 x

theorem h328 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m328.Mem u ((D : ℝ)*v328 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h59 hu hx) (by decide +kernel)

def m329 : Model dimension := ⟨357749620025775701356307,![60448925055, 4717643626, -13002502528, -48084604792, 82639643451, 35834689765, 6506763500, 34263410660, 24302057819, 0, 0, 0, 0, 0, 71027547906, 0, 0, 0, 0, 0, -108706412944, 0, 0, -412865951864, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],17⟩

def v329 (x : Fin dimension → ℝ) : ℝ := v327 x+v328 x

theorem h329 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m329.Mem u ((D : ℝ)*v329 x) := by simpa only [v329,mul_add,mul_neg] using (round_mem (b := m329) hu (add_mem (h327 hu hx) (h328 hu hx)) (by decide +kernel))

def m330 : Model dimension := ⟨-49913077605389941437992,![-12224925449, -6069105889, -2191165664, -21338075168, -45770393203, 22798233458, 33465984304, -44078841873, -40460832736, 0, 0, 0, 0, 0, -9909733826, 0, 0, 0, 0, 0, 15166673343, 0, 0, 57602885209, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v330 (x : Fin dimension → ℝ) : ℝ := v113 x*v329 x

theorem h330 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m330.Mem u ((D : ℝ)*v330 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h329 hu hx) (by decide +kernel)

def m331 : Model dimension := ⟨-14437833719088275797345,![-3492243216, -5633281872, -4301124800, -6501128133, -31769219672, 27263264174, 10014219565, -40913529178, -32928224448, 0, 0, 16044495672, 0, 0, -19819467652, 0, 0, -79729362644, 0, 0, 15166673343, 0, 0, 57602885209, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],19⟩

def v331 (x : Fin dimension → ℝ) : ℝ := v324 x+v330 x

theorem h331 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m331.Mem u ((D : ℝ)*v331 x) := by simpa only [v331,mul_add,mul_neg] using (round_mem (b := m331) hu (add_mem (h324 hu hx) (h330 hu hx)) (by decide +kernel))

def m332 : Model dimension := ⟨-50243586476520553507952,![0, 0, 0, -56801065424, -8440152981, 5259095671, 63602362411, 0, -13981707058, 0, 0, 0, 0, 0, 0, 0, 0, 79181386427, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v332 (x : Fin dimension → ℝ) : ℝ := v112 x*v53 x

theorem h332 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m332.Mem u ((D : ℝ)*v332 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h53 hu hx) (by decide +kernel)

def m333 : Model dimension := ⟨47532776431112621760597,![3610322375, 5152862092, 3814262384, 26709296405, 32607649779, -26472223574, -32734555301, 37424325350, 35302380728, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -57206983247, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],8⟩

def v333 (x : Fin dimension → ℝ) : ℝ := v113 x*v59 x

theorem h333 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m333.Mem u ((D : ℝ)*v333 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h59 hu hx) (by decide +kernel)

def m334 : Model dimension := ⟨-2710810045407931747355,![3610322375, 5152862092, 3814262384, -30091769019, 24167496798, -21213127903, 30867807110, 37424325350, 21320673670, 0, 0, 0, 0, 0, 0, 0, 0, 79181386427, 0, 0, 0, 0, 0, -57206983247, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],13⟩

def v334 (x : Fin dimension → ℝ) : ℝ := v332 x+v333 x

theorem h334 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m334.Mem u ((D : ℝ)*v334 x) := by simpa only [v334,mul_add,mul_neg] using (round_mem (b := m334) hu (add_mem (h332 hu hx) (h333 hu hx)) (by decide +kernel))

def m335 : Model dimension := ⟨897552514392230730221999,![149511215658, 0, -43156739297, -104557413983, 150775075217, 149279287400, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -870805929145, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v335 (x : Fin dimension → ℝ) : ℝ := v111 x*v62 x

theorem h335 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m335.Mem u ((D : ℝ)*v335 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h62 hu hx) (by decide +kernel)

def m336 : Model dimension := ⟨894841704346822798474644,![153121538033, 5152862092, -39342476913, -134649183002, 174942572015, 128066159497, 30867807110, 37424325350, 21320673670, 0, 0, 0, 0, 0, 0, 0, 0, 79181386427, 0, 0, 0, 0, 0, -57206983247, 0, 0, -870805929145, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],23⟩

def v336 (x : Fin dimension → ℝ) : ℝ := v334 x+v335 x

theorem h336 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m336.Mem u ((D : ℝ)*v336 x) := by simpa only [v336,mul_add,mul_neg] using (round_mem (b := m336) hu (add_mem (h334 hu hx) (h335 hu hx)) (by decide +kernel))

def m337 : Model dimension := ⟨-901034472550934761457875,![-304272446698, -5188522567, 82938908448, 240544058300, -327513256106, -278810843963, -31081428328, -37683321071, -21468223778, 0, 0, 0, 0, 0, 0, 0, 0, -79729362644, 0, 0, 0, 0, 0, 57602885210, 0, 0, 876832357332, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],36⟩

def v337 (x : Fin dimension → ℝ) : ℝ := v111 x*v336 x

theorem h337 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m337.Mem u ((D : ℝ)*v337 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h336 hu hx) (by decide +kernel)

def m338 : Model dimension := ⟨-915472306270023037255220,![-307764689914, -10821804439, 78637783648, 234042930167, -359282475778, -251547579789, -21067208763, -78596850249, -54396448226, 0, 0, 16044495672, 0, 0, -19819467652, 0, 0, -159458725288, 0, 0, 15166673343, 0, 0, 115205770419, 0, 0, 876832357332, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],55⟩

def v338 (x : Fin dimension → ℝ) : ℝ := v331 x+v337 x

theorem h338 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m338.Mem u ((D : ℝ)*v338 x) := by simpa only [v338,mul_add,mul_neg] using (round_mem (b := m338) hu (add_mem (h331 hu hx) (h337 hu hx)) (by decide +kernel))

def m339 : Model dimension := ⟨3120625504955037738903541,![1066692114398, 15001183692, -293764927308, -929522074285, 1120117499634, 1002351229391, 205532738181, 108950942036, 36641862282, -16238969895, 0, 0, 21032079436, 0, 0, 169090364674, 0, 0, -15106551916, 0, 0, -147001017484, 0, 0, -1030266258883, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],106⟩

def v339 (x : Fin dimension → ℝ) : ℝ := -(v298 x)

theorem h339 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m339.Mem u ((D : ℝ)*v339 x) := by simpa only [v339,mul_add,mul_neg] using (round_mem (b := m339) hu (neg_mem (h298 hu hx)) (by decide +kernel))

def m340 : Model dimension := ⟨915472306270023037255220,![307764689914, 10821804439, -78637783648, -234042930167, 359282475778, 251547579789, 21067208763, 78596850249, 54396448226, 0, 0, -16044495672, 0, 0, 19819467652, 0, 0, 159458725288, 0, 0, -15166673343, 0, 0, -115205770419, 0, 0, -876832357332, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],55⟩

def v340 (x : Fin dimension → ℝ) : ℝ := -(v338 x)

theorem h340 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m340.Mem u ((D : ℝ)*v340 x) := by simpa only [v340,mul_add,mul_neg] using (round_mem (b := m340) hu (neg_mem (h338 hu hx)) (by decide +kernel))

def m341 : Model dimension := ⟨3337031973142119842215847,![1140664166717, 16041472947, -314136686205, -993981775995, 1496472382627, 1291688691766, 219785846699, -261614031092, 323158120934, -17365096089, 0, 0, 22490594090, 0, 0, 180816298646, 0, 0, -16154148156, 0, 0, -157195118302, 0, 0, -1101712282132, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],125⟩

def v341 (x : Fin dimension → ℝ) : ℝ := v339 x*v12 x

theorem h341 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m341.Mem u ((D : ℝ)*v341 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h339 hu hx) (h12 hu hx) (by decide +kernel)

def m342 : Model dimension := ⟨114855627331327348630319,![39474074998, 656196955, -10775835691, 94031527454, 41723599395, 24665239165, -136201526388, 4765842339, 33520414552, 0, -1543132880, 0, 0, 1810027521, 0, 0, 15095890813, 0, 0, -1295289910, 0, 0, -11211578026, 0, 0, -87669892497, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],15⟩

def v342 (x : Fin dimension → ℝ) : ℝ := v318 x*v24 x

theorem h342 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m342.Mem u ((D : ℝ)*v342 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h318 hu hx) (h24 hu hx) (by decide +kernel)

def m343 : Model dimension := ⟨3451887600473447190846166,![1180138241715, 16697669902, -324912521896, -899950248541, 1538195982022, 1316353930931, 83584320311, -256848188753, 356678535486, -17365096089, -1543132880, 0, 22490594090, 1810027521, 0, 180816298646, 15095890813, 0, -16154148156, -1295289910, 0, -157195118302, -11211578026, 0, -1101712282132, -87669892497, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],140⟩

def v343 (x : Fin dimension → ℝ) : ℝ := v341 x+v342 x

theorem h343 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m343.Mem u ((D : ℝ)*v343 x) := by simpa only [v343,mul_add,mul_neg] using (round_mem (b := m343) hu (add_mem (h341 hu hx) (h342 hu hx)) (by decide +kernel))

def m344 : Model dimension := ⟨-185333718455228256970655,![-62305734428, -2190831163, 15919905774, -33548511373, -82916139714, -50924804619, -107613514951, 14339464721, -11012344067, 0, 0, 3248144180, 0, 0, -4012372207, 0, 0, -32281783179, 0, 0, 3070432549, 0, 0, 23322948901, 0, 0, 177511214849, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],18⟩

def v344 (x : Fin dimension → ℝ) : ℝ := v340 x*v36 x

theorem h344 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m344.Mem u ((D : ℝ)*v344 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h340 hu hx) (h36 hu hx) (by decide +kernel)

def m345 : Model dimension := ⟨3266553882018218933875511,![1117832507287, 14506838739, -308992616122, -933498759914, 1455279842308, 1265429126312, -24029194640, -242508724032, 345666191419, -17365096089, -1543132880, 3248144180, 22490594090, 1810027521, -4012372207, 180816298646, 15095890813, -32281783179, -16154148156, -1295289910, 3070432549, -157195118302, -11211578026, 23322948901, -1101712282132, -87669892497, 177511214849, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],158⟩

def v345 (x : Fin dimension → ℝ) : ℝ := v343 x+v344 x

theorem h345 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m345.Mem u ((D : ℝ)*v345 x) := by simpa only [v345,mul_add,mul_neg] using (round_mem (b := m345) hu (add_mem (h343 hu hx) (h344 hu hx)) (by decide +kernel))

def m346 : Model dimension := ⟨-1862488222948942143139892,![-636635667248, -415167714406, -160363103123, 554768239117, -668521630703, -598234987516, -122668453387, 238979138664, -119143712846, 9691931997, 0, 0, -12552611709, 0, 0, -100918489681, 0, 0, 9016069050, 0, 0, 87734867061, 0, 0, 614895562003, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],78⟩

def v346 (x : Fin dimension → ℝ) : ℝ := v339 x*v16 x

theorem h346 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m346.Mem u ((D : ℝ)*v346 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h339 hu hx) (h16 hu hx) (by decide +kernel)

def m347 : Model dimension := ⟨-988497502112940276212823,![-489009467389, -5647516500, 111100202959, 308233781140, -359091450189, -315747770631, 37784855356, -41016912772, -182240502846, 0, 13280872979, 0, 0, -15577884380, 0, 0, -129921804505, 0, 0, 11147828545, 0, 0, 96491718614, 0, 0, 754525239703, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],54⟩

def v347 (x : Fin dimension → ℝ) : ℝ := v318 x*v28 x

theorem h347 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m347.Mem u ((D : ℝ)*v347 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h318 hu hx) (h28 hu hx) (by decide +kernel)

def m348 : Model dimension := ⟨-2850985725061882419352715,![-1125645134637, -420815230906, -49262900164, 863002020257, -1027613080892, -913982758147, -84883598031, 197962225892, -301384215692, 9691931997, 13280872979, 0, -12552611709, -15577884380, 0, -100918489681, -129921804505, 0, 9016069050, 11147828545, 0, 87734867061, 96491718614, 0, 614895562003, 754525239703, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],132⟩

def v348 (x : Fin dimension → ℝ) : ℝ := v346 x+v347 x

theorem h348 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m348.Mem u ((D : ℝ)*v348 x) := by simpa only [v348,mul_add,mul_neg] using (round_mem (b := m348) hu (add_mem (h346 hu hx) (h347 hu hx)) (by decide +kernel))

def m349 : Model dimension := ⟨679590312837044757776254,![321506936567, 21879804859, -58375852141, -173739071122, 266709204024, 186733445973, 51040666488, -101444838293, 40380576249, 0, 0, -11910446398, 0, 0, 14712753329, 0, 0, 118372346450, 0, 0, -11258805112, 0, 0, -85521675559, 0, 0, -650906392191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],48⟩

def v349 (x : Fin dimension → ℝ) : ℝ := v340 x*v40 x

theorem h349 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m349.Mem u ((D : ℝ)*v349 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h340 hu hx) (h40 hu hx) (by decide +kernel)

def m350 : Model dimension := ⟨-2171395412224837661576461,![-804138198070, -398935426047, -107638752305, 689262949135, -760903876868, -727249312174, -33842931543, 96517387599, -261003639443, 9691931997, 13280872979, -11910446398, -12552611709, -15577884380, 14712753329, -100918489681, -129921804505, 118372346450, 9016069050, 11147828545, -11258805112, 87734867061, 96491718614, -85521675559, 614895562003, 754525239703, -650906392191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],180⟩

def v350 (x : Fin dimension → ℝ) : ℝ := v348 x+v349 x

theorem h350 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m350.Mem u ((D : ℝ)*v350 x) := by simpa only [v350,mul_add,mul_neg] using (round_mem (b := m350) hu (add_mem (h348 hu hx) (h349 hu hx)) (by decide +kernel))

def m351 : Model dimension := ⟨-799680924363426248109459,![-273346909041, 392088532489, -297873312630, 238196179067, -521093069959, -173154946136, -52669123480, -27919399460, -9389719546, 4161343434, 0, 0, -5389609454, 0, 0, -43330524252, 0, 0, 3871153838, 0, 0, 37669982943, 0, 0, 264012542657, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],38⟩

def v351 (x : Fin dimension → ℝ) : ℝ := v339 x*v20 x

theorem h351 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m351.Mem u ((D : ℝ)*v351 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h339 hu hx) (h20 hu hx) (by decide +kernel)

def m352 : Model dimension := ⟨873471972131778117862835,![445698558225, 4990348852, -123948636460, -374118694151, 317306130265, 424280350720, 69904302623, 36244020459, 11852850758, 0, -11735457386, 0, 0, 13765179338, 0, 0, 114803582773, 0, 0, -9850622549, 0, 0, -85263555621, 0, 0, -666725659638, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],51⟩

def v352 (x : Fin dimension → ℝ) : ℝ := v318 x*v32 x

theorem h352 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m352.Mem u ((D : ℝ)*v352 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h318 hu hx) (h32 hu hx) (by decide +kernel)

def m353 : Model dimension := ⟨73791047768351869753376,![172351649184, 397078881341, -421821949090, -135922515084, -203786939694, 251125404584, 17235179143, 8324620999, 2463131212, 4161343434, -11735457386, 0, -5389609454, 13765179338, 0, -43330524252, 114803582773, 0, 3871153838, -9850622549, 0, 37669982943, -85263555621, 0, 264012542657, -666725659638, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],89⟩

def v353 (x : Fin dimension → ℝ) : ℝ := v351 x+v352 x

theorem h353 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m353.Mem u ((D : ℝ)*v353 x) := by simpa only [v353,mul_add,mul_neg] using (round_mem (b := m353) hu (add_mem (h351 hu hx) (h352 hu hx)) (by decide +kernel))

def m354 : Model dimension := ⟨684858639076629524245163,![333660923448, -23580415362, -58828393956, -205901690055, 391800646491, 188181042700, 15760236354, 58797771957, 40693614922, 0, 0, -12002778670, 0, 0, 14826809670, 0, 0, 119289993637, 0, 0, -11346085724, 0, 0, -86184657474, 0, 0, -655952354678, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],48⟩

def v354 (x : Fin dimension → ℝ) : ℝ := v340 x*v44 x

theorem h354 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m354.Mem u ((D : ℝ)*v354 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h340 hu hx) (h44 hu hx) (by decide +kernel)

def m355 : Model dimension := ⟨758649686844981393998539,![506012572632, 373498465979, -480650343046, -341824205139, 188013706797, 439306447284, 32995415497, 67122392956, 43156746134, 4161343434, -11735457386, -12002778670, -5389609454, 13765179338, 14826809670, -43330524252, 114803582773, 119289993637, 3871153838, -9850622549, -11346085724, 37669982943, -85263555621, -86184657474, 264012542657, -666725659638, -655952354678, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],137⟩

def v355 (x : Fin dimension → ℝ) : ℝ := v353 x+v354 x

theorem h355 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m355.Mem u ((D : ℝ)*v355 x) := by simpa only [v355,mul_add,mul_neg] using (round_mem (b := m355) hu (add_mem (h353 hu hx) (h354 hu hx)) (by decide +kernel))

def m356 : Model dimension := ⟨6646189564183366452824453,![3287917625428, 183418107200, -754511730133, -2038552990626, 2941685706657, 2605460586699, -579232439156, -2155664161938, 1806622873857, -74359871102, 3521654028, 13909026550, 333349184943, -23207657751, -59470238958, 242509542763, 9945279479, -43296099616, -956418783181, 74098056927, 181787323862, -383057124685, 4897506881, 56833964321, -1140788309457, -84560377272, 183807262551, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],834⟩

def v356 (x : Fin dimension → ℝ) : ℝ := v276 x+v345 x

theorem h356 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m356.Mem u ((D : ℝ)*v356 x) := by simpa only [v356,mul_add,mul_neg] using (round_mem (b := m356) hu (add_mem (h276 hu hx) (h345 hu hx)) (by decide +kernel))

def m357 : Model dimension := ⟨-3043021000771957429068793,![-1189923538762, -892795513026, -348139962148, 862355128232, -920453040695, -1107992277400, 126483684784, 934886407984, -434552445739, 41502264677, -30308886820, -51002266523, -186051238371, 199735200180, 218068242705, -135351165642, -85593402355, 158760155077, 533803312110, -637720117727, -666586227932, 213794590278, -42150075105, -208401428055, 636704954684, 727763398738, -673993033213, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],836⟩

def v357 (x : Fin dimension → ℝ) : ℝ := v277 x+v350 x

theorem h357 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m357.Mem u ((D : ℝ)*v357 x) := by simpa only [v357,mul_add,mul_neg] using (round_mem (b := m357) hu (add_mem (h277 hu hx) (h350 hu hx)) (by decide +kernel))

def m358 : Model dimension := ⟨-462286560443771887470166,![-367461144854, 705865070823, -674216431275, 245389680642, -369967196532, -40139519635, 81804026132, 693931116659, -325936713274, 17819478787, 26782023311, -51397646760, -79883257486, -176493212003, 219758753331, -58114593113, 75633411109, 159990897003, 229194644453, 563512449661, -671753743786, 91795187465, 37245323482, -210016999512, 273376658405, -643077933715, -679217968169, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],578⟩

def v358 (x : Fin dimension → ℝ) : ℝ := v278 x+v355 x

theorem h358 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m358.Mem u ((D : ℝ)*v358 x) := by simpa only [v358,mul_add,mul_neg] using (round_mem (b := m358) hu (add_mem (h278 hu hx) (h355 hu hx)) (by decide +kernel))

def m359 : Model dimension := ⟨-6646189564183366452824453,![-3287917625428, -183418107200, 754511730133, 2038552990626, -2941685706657, -2605460586699, 579232439156, 2155664161938, -1806622873857, 74359871102, -3521654028, -13909026550, -333349184943, 23207657751, 59470238958, -242509542763, -9945279479, 43296099616, 956418783181, -74098056927, -181787323862, 383057124685, -4897506881, -56833964321, 1140788309457, 84560377272, -183807262551, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],834⟩

def v359 (x : Fin dimension → ℝ) : ℝ := -(v356 x)

theorem h359 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m359.Mem u ((D : ℝ)*v359 x) := by simpa only [v359,mul_add,mul_neg] using (round_mem (b := m359) hu (neg_mem (h356 hu hx)) (by decide +kernel))

def m360 : Model dimension := ⟨3043021000771957429068793,![1189923538762, 892795513026, 348139962148, -862355128232, 920453040695, 1107992277400, -126483684784, -934886407984, 434552445739, -41502264677, 30308886820, 51002266523, 186051238371, -199735200180, -218068242705, 135351165642, 85593402355, -158760155077, -533803312110, 637720117727, 666586227932, -213794590278, 42150075105, 208401428055, -636704954684, -727763398738, 673993033213, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],836⟩

def v360 (x : Fin dimension → ℝ) : ℝ := -(v357 x)

theorem h360 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m360.Mem u ((D : ℝ)*v360 x) := by simpa only [v360,mul_add,mul_neg] using (round_mem (b := m360) hu (neg_mem (h357 hu hx)) (by decide +kernel))

def m361 : Model dimension := ⟨35802162047218286337579,![0, 0, 0, 40474836519, 6014214867, -3747483184, -45321248846, 0, 9962969941, -122647861952, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v361 (x : Fin dimension → ℝ) : ℝ := v101 x*v45 x

theorem h361 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m361.Mem u ((D : ℝ)*v361 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h101 hu hx) (h45 hu hx) (by decide +kernel)

def m362 : Model dimension := ⟨-107956888386467294790865,![-8199798097, -11703228793, -8662988559, -60662404922, -74058800518, 60123962881, 74347029531, -84998479326, -80179098764, 0, 0, 0, 79424359791, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v362 (x : Fin dimension → ℝ) : ℝ := v106 x*v48 x

theorem h362 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m362.Mem u ((D : ℝ)*v362 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h106 hu hx) (h48 hu hx) (by decide +kernel)

def m363 : Model dimension := ⟨-72154726339249008453286,![-8199798097, -11703228793, -8662988559, -20187568403, -68044585651, 56376479697, 29025780685, -84998479326, -70216128823, -122647861952, 0, 0, 79424359791, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],15⟩

def v363 (x : Fin dimension → ℝ) : ℝ := v361 x+v362 x

theorem h363 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m363.Mem u ((D : ℝ)*v363 x) := by simpa only [v363,mul_add,mul_neg] using (round_mem (b := m363) hu (add_mem (h361 hu hx) (h362 hu hx)) (by decide +kernel))

def m364 : Model dimension := ⟨753121406816798561577234,![129271866171, -11703228793, -48344485024, -116325384209, 70589164526, 193634891979, 29025780685, -84998479326, -70216128823, -122647861952, 0, 0, 79424359791, 0, 0, -638543326263, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],25⟩

def v364 (x : Fin dimension → ℝ) : ℝ := v363 x+v282 x

theorem h364 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m364.Mem u ((D : ℝ)*v364 x) := by simpa only [v364,mul_add,mul_neg] using (round_mem (b := m364) hu (add_mem (h363 hu hx) (h282 hu hx)) (by decide +kernel))

def m365 : Model dimension := ⟨-99715687318504420525635,![-17116009278, 1549544990, 6400964716, -97328102144, -26096939748, -15200441705, 122385010052, 11254071004, -18451885860, 16238969895, 0, 0, -10516039718, 0, 0, 84545182337, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14⟩

def v365 (x : Fin dimension → ℝ) : ℝ := v101 x*v364 x

theorem h365 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m365.Mem u ((D : ℝ)*v365 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h101 hu hx) (h364 hu hx) (by decide +kernel)

def m366 : Model dimension := ⟨102450406414356615955800,![0, 0, 0, 115821593272, 17210099114, -10723686875, -129689943232, 0, 28509739669, 0, 0, 0, -75373216673, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v366 (x : Fin dimension → ℝ) : ℝ := v101 x*v48 x

theorem h366 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m366.Mem u ((D : ℝ)*v366 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h101 hu hx) (h48 hu hx) (by decide +kernel)

def m367 : Model dimension := ⟨-444069599224404776924859,![-33729029328, -48140032541, -35634315838, -249528587237, -304633287941, 247313761070, 305818888454, -349632535849, -329808507695, 0, 0, 0, 0, 0, 0, 0, 0, 0, 108275495467, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],33⟩

def v367 (x : Fin dimension → ℝ) : ℝ := v106 x*v54 x

theorem h367 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m367.Mem u ((D : ℝ)*v367 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h106 hu hx) (h54 hu hx) (by decide +kernel)

def m368 : Model dimension := ⟨-341619192810048160969059,![-33729029328, -48140032541, -35634315838, -133706993965, -287423188827, 236590074195, 176128945222, -349632535849, -301298768026, 0, 0, 0, -75373216673, 0, 0, 0, 0, 0, 108275495467, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],42⟩

def v368 (x : Fin dimension → ℝ) : ℝ := v366 x+v367 x

theorem h368 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m368.Mem u ((D : ℝ)*v368 x) := by simpa only [v368,mul_add,mul_neg] using (round_mem (b := m368) hu (add_mem (h366 hu hx) (h367 hu hx)) (by decide +kernel))

def m369 : Model dimension := ⟨-187325915957323524878385,![-8027385112, -48140032541, -43053151636, -151680879352, -261504281521, 262251848910, 176128945222, -349632535849, -301298768026, 0, 0, 0, -75373216673, 0, 0, 0, 0, 0, 108275495467, 0, 0, -526811415680, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],45⟩

def v369 (x : Fin dimension → ℝ) : ℝ := v368 x+v288 x

theorem h369 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m369.Mem u ((D : ℝ)*v369 x) := by simpa only [v369,mul_add,mul_neg] using (round_mem (b := m369) hu (add_mem (h368 hu hx) (h288 hu hx)) (by decide +kernel))

def m370 : Model dimension := ⟨-26135633575250139515438,![-3105093160, -9549749890, -8104008763, -35848411491, -54414103603, 51144873812, 42572350629, -69358143205, -61447896615, 0, 0, 0, -10516039718, 0, 0, 0, 0, 0, 15106551916, 0, 0, -73500508742, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14⟩

def v370 (x : Fin dimension → ℝ) : ℝ := v106 x*v369 x

theorem h370 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m370.Mem u ((D : ℝ)*v370 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h106 hu hx) (h369 hu hx) (by decide +kernel)

def m371 : Model dimension := ⟨-125851320893754560041073,![-20221102438, -8000204900, -1703044047, -133176513635, -80511043351, 35944432107, 164957360681, -58104072201, -79899782475, 16238969895, 0, 0, -21032079436, 0, 0, 84545182337, 0, 0, 15106551916, 0, 0, -73500508742, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],28⟩

def v371 (x : Fin dimension → ℝ) : ℝ := v365 x+v370 x

theorem h371 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m371.Mem u ((D : ℝ)*v371 x) := by simpa only [v371,mul_add,mul_neg] using (round_mem (b := m371) hu (add_mem (h365 hu hx) (h370 hu hx)) (by decide +kernel))

def m372 : Model dimension := ⟨108518202093964339772033,![0, 0, 0, 122681319728, 18229395852, -11358815062, -137371045775, 0, 30198276408, 0, 0, 0, 0, 0, 0, -83964107214, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v372 (x : Fin dimension → ℝ) : ℝ := v101 x*v51 x

theorem h372 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m372.Mem u ((D : ℝ)*v372 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h101 hu hx) (h51 hu hx) (by decide +kernel)

def m373 : Model dimension := ⟨-21378979942886765841939,![-1623827082, -2317620463, -1715553879, -12013131885, -14666054520, 11906502825, 14723133252, -16832467218, -15878072904, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 72995343149, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v373 (x : Fin dimension → ℝ) : ℝ := v106 x*v57 x

theorem h373 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m373.Mem u ((D : ℝ)*v373 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h106 hu hx) (h57 hu hx) (by decide +kernel)

def m374 : Model dimension := ⟨87139222151077573930094,![-1623827082, -2317620463, -1715553879, 110668187843, 3563341332, 547687763, -122647912523, -16832467218, 14320203504, 0, 0, 0, 0, 0, 0, -83964107214, 0, 0, 0, 0, 0, 72995343149, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14⟩

def v374 (x : Fin dimension → ℝ) : ℝ := v372 x+v373 x

theorem h374 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m374.Mem u ((D : ℝ)*v374 x) := by simpa only [v374,mul_add,mul_neg] using (round_mem (b := m374) hu (add_mem (h372 hu hx) (h373 hu hx)) (by decide +kernel))

def m375 : Model dimension := ⟨3322748128382624684449127,![537352793459, -2317620463, -157292333839, -266253378829, 547096079960, 538688224479, -122647912523, -16832467218, 14320203504, 0, 0, 0, 0, 0, 0, -83964107214, 0, 0, 0, 0, 0, 72995343149, 0, 0, -1023185286596, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],44⟩

def v375 (x : Fin dimension → ℝ) : ℝ := v374 x+v295 x

theorem h375 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m375.Mem u ((D : ℝ)*v375 x) := by simpa only [v375,mul_add,mul_neg] using (round_mem (b := m375) hu (add_mem (h374 hu hx) (h295 hu hx)) (by decide +kernel))

def m376 : Model dimension := ⟨-3345743266919155403167564,![-1098393977331, 2333659597, 319253214563, 657847295209, -1112915892649, -1098874107598, 123496699621, 16948956612, -14419306731, 0, 0, 0, 0, 0, 0, 84545182337, 0, 0, 0, 0, 0, -73500508742, 0, 0, 1030266258883, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],78⟩

def v376 (x : Fin dimension → ℝ) : ℝ := v111 x*v375 x

theorem h376 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m376.Mem u ((D : ℝ)*v376 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h375 hu hx) (by decide +kernel)

def m377 : Model dimension := ⟨-3471594587812909963208637,![-1118615079769, -5666545303, 317550170516, 524670781574, -1193426936000, -1062929675491, 288454060302, -41155115589, -94319089206, 16238969895, 0, 0, -21032079436, 0, 0, 169090364674, 0, 0, 15106551916, 0, 0, -147001017484, 0, 0, 1030266258883, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],106⟩

def v377 (x : Fin dimension → ℝ) : ℝ := v371 x+v376 x

theorem h377 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m377.Mem u ((D : ℝ)*v377 x) := by simpa only [v377,mul_add,mul_neg] using (round_mem (b := m377) hu (add_mem (h371 hu hx) (h376 hu hx)) (by decide +kernel))

def m378 : Model dimension := ⟨-292977172220486115206323,![0, 0, 0, -331214721996, -49215677601, 30666500665, 370874007857, 0, -81529231568, 0, -131701905458, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],21⟩

def v378 (x : Fin dimension → ℝ) : ℝ := v101 x*v46 x

theorem h378 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m378.Mem u ((D : ℝ)*v378 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h101 hu hx) (h46 hu hx) (by decide +kernel)

def m379 : Model dimension := ⟨-11038345929087147934534,![-838410678, -1196628486, -885770847, -6202592724, -7572343659, 6147538252, 7601814419, -8690900898, -8198130213, 0, 0, 0, 0, 77240293584, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v379 (x : Fin dimension → ℝ) : ℝ := v106 x*v49 x

theorem h379 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m379.Mem u ((D : ℝ)*v379 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h106 hu hx) (h49 hu hx) (by decide +kernel)

def m380 : Model dimension := ⟨-304015518149573263140857,![-838410678, -1196628486, -885770847, -337417314720, -56788021260, 36814038917, 378475822276, -8690900898, -89727361781, 0, -131701905458, 0, 0, 77240293584, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],25⟩

def v380 (x : Fin dimension → ℝ) : ℝ := v378 x+v379 x

theorem h380 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m380.Mem u ((D : ℝ)*v380 x) := by simpa only [v380,mul_add,mul_neg] using (round_mem (b := m380) hu (add_mem (h378 hu hx) (h379 hu hx)) (by decide +kernel))

def m381 : Model dimension := ⟨-157638948426673923516699,![23544495650, -1196628486, -7923950070, -354468969473, -32198999497, 61159121427, 378475822276, -8690900898, -89727361781, 0, -131701905458, 0, 0, 77240293584, 0, 0, -644195198648, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],29⟩

def v381 (x : Fin dimension → ℝ) : ℝ := v380 x+v302 x

theorem h381 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m381.Mem u ((D : ℝ)*v381 x) := by simpa only [v381,mul_add,mul_neg] using (round_mem (b := m381) hu (add_mem (h380 hu hx) (h302 hu hx)) (by decide +kernel))

def m382 : Model dimension := ⟨20871901858388980533170,![-3117366662, 158437446, 1049156378, 70528799368, 7769410533, -10282366926, -76532739295, 1150703125, 17688390562, 0, 17437754265, 0, 0, -10226862354, 0, 0, 85293508349, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v382 (x : Fin dimension → ℝ) : ℝ := v101 x*v381 x

theorem h382 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m382.Mem u ((D : ℝ)*v382 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h101 hu hx) (h381 hu hx) (by decide +kernel)

def m383 : Model dimension := ⟨10475320690319160838970,![0, 0, 0, 11842494089, 1759693433, -1096472556, -13260501283, 0, 2915055941, 0, 0, 0, 0, -73300551614, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v383 (x : Fin dimension → ℝ) : ℝ := v101 x*v49 x

theorem h383 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m383.Mem u ((D : ℝ)*v383 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h101 hu hx) (h49 hu hx) (by decide +kernel)

def m384 : Model dimension := ⟨-138226512919542468875365,![-10498908541, -14984652950, -11091971230, -77671307714, -94823868116, 76981893941, 95192912574, -108830882182, -102660213691, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 104910520800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14⟩

def v384 (x : Fin dimension → ℝ) : ℝ := v106 x*v55 x

theorem h384 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m384.Mem u ((D : ℝ)*v384 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h106 hu hx) (h55 hu hx) (by decide +kernel)

def m385 : Model dimension := ⟨-127751192229223308036395,![-10498908541, -14984652950, -11091971230, -65828813625, -93064174683, 75885421385, 81932411291, -108830882182, -99745157750, 0, 0, 0, 0, -73300551614, 0, 0, 0, 0, 0, 104910520800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],17⟩

def v385 (x : Fin dimension → ℝ) : ℝ := v383 x+v384 x

theorem h385 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m385.Mem u ((D : ℝ)*v385 x) := by simpa only [v385,mul_add,mul_neg] using (round_mem (b := m385) hu (add_mem (h383 hu hx) (h384 hu hx)) (by decide +kernel))

def m386 : Model dimension := ⟨-10369859657857755558820,![9054070752, -14984652950, -16735981454, -79502764048, -73345908661, 95408069252, 81932411291, -108830882182, -99745157750, 0, 0, 0, 0, -73300551614, 0, 0, 0, 0, 0, 104910520800, 0, 0, -454034452164, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],20⟩

def v386 (x : Fin dimension → ℝ) : ℝ := v385 x+v308 x

theorem h386 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m386.Mem u ((D : ℝ)*v386 x) := by simpa only [v386,mul_add,mul_neg] using (round_mem (b := m386) hu (add_mem (h385 hu hx) (h308 hu hx)) (by decide +kernel))

def m387 : Model dimension := ⟨-1446798489464123801049,![1153329494, -2247494888, -2451095329, -11905167670, -11225699341, 14117053208, 12427547342, -16323157579, -14990933535, 0, 0, 0, 0, -10226862354, 0, 0, 0, 0, 0, 14637072056, 0, 0, -63346697181, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],7⟩

def v387 (x : Fin dimension → ℝ) : ℝ := v106 x*v386 x

theorem h387 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m387.Mem u ((D : ℝ)*v387 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h106 hu hx) (h386 hu hx) (by decide +kernel)

def m388 : Model dimension := ⟨19425103368924856732121,![-1964037168, -2089057442, -1401938951, 58623631698, -3456288808, 3834686282, -64105191953, -15172454454, 2697457027, 0, 17437754265, 0, 0, -20453724708, 0, 0, 85293508349, 0, 0, 14637072056, 0, 0, -63346697181, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],16⟩

def v388 (x : Fin dimension → ℝ) : ℝ := v382 x+v387 x

theorem h388 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m388.Mem u ((D : ℝ)*v388 x) := by simpa only [v388,mul_add,mul_neg] using (round_mem (b := m388) hu (add_mem (h382 hu hx) (h387 hu hx)) (by decide +kernel))

def m389 : Model dimension := ⟨19247523994501998940835,![0, 0, 0, 21759590553, 3233289230, -2014676444, -24365059950, 0, 5356171025, 0, 0, 0, 0, 0, 0, 0, -84707290016, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v389 (x : Fin dimension → ℝ) : ℝ := v101 x*v52 x

theorem h389 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m389.Mem u ((D : ℝ)*v389 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h101 hu hx) (h52 hu hx) (by decide +kernel)

def m390 : Model dimension := ⟨-16264436182192798612255,![-1235355102, -1763170657, -1305137881, -9139202030, -11157459730, 9058082091, 11200883382, -12805596412, -12079524100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 62911318265, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v390 (x : Fin dimension → ℝ) : ℝ := v106 x*v58 x

theorem h390 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m390.Mem u ((D : ℝ)*v390 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h106 hu hx) (h58 hu hx) (by decide +kernel)

def m391 : Model dimension := ⟨2983087812309200328580,![-1235355102, -1763170657, -1305137881, 12620388523, -7924170500, 7043405647, -13164176568, -12805596412, -6723353075, 0, 0, 0, 0, 0, 0, 0, -84707290016, 0, 0, 0, 0, 0, 62911318265, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],8⟩

def v391 (x : Fin dimension → ℝ) : ℝ := v389 x+v390 x

theorem h391 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m391.Mem u ((D : ℝ)*v391 x) := by simpa only [v391,mul_add,mul_neg] using (round_mem (b := m391) hu (add_mem (h389 hu hx) (h390 hu hx)) (by decide +kernel))

def m392 : Model dimension := ⟨1320198417392174299528120,![218181851191, -1763170657, -64640394220, -140824258237, 213347829979, 226120242488, -13164176568, -12805596412, -6723353075, 0, 0, 0, 0, 0, 0, 0, -84707290016, 0, 0, 0, 0, 0, 62911318265, 0, 0, -983880858909, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],21⟩

def v392 (x : Fin dimension → ℝ) : ℝ := v391 x+v315 x

theorem h392 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m392.Mem u ((D : ℝ)*v392 x) := by simpa only [v392,mul_add,mul_neg] using (round_mem (b := m392) hu (add_mem (h391 hu hx) (h315 hu hx)) (by decide +kernel))

def m393 : Model dimension := ⟨-1329334874424329407218292,![-441127821094, 1775372711, 129005735895, 296655308148, -438132205882, -448777649020, 13255279490, 12894217774, 6769882162, 0, 0, 0, 0, 0, 0, 0, 85293508349, 0, 0, 0, 0, 0, -63346697181, 0, 0, 990689824193, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],37⟩

def v393 (x : Fin dimension → ℝ) : ℝ := v111 x*v392 x

theorem h393 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m393.Mem u ((D : ℝ)*v393 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h392 hu hx) (by decide +kernel)

def m394 : Model dimension := ⟨-1309909771055404550486171,![-443091858262, -313684731, 127603796944, 355278939846, -441588494690, -444942962738, -50849912463, -2278236680, 9467339189, 0, 17437754265, 0, 0, -20453724708, 0, 0, 170587016698, 0, 0, 14637072056, 0, 0, -126693394362, 0, 0, 990689824193, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],53⟩

def v394 (x : Fin dimension → ℝ) : ℝ := v388 x+v393 x

theorem h394 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m394.Mem u ((D : ℝ)*v394 x) := by simpa only [v394,mul_add,mul_neg] using (round_mem (b := m394) hu (add_mem (h388 hu hx) (h393 hu hx)) (by decide +kernel))

def m395 : Model dimension := ⟨144530715372038982119780,![0, 0, 0, 163393961205, 24278946504, -15128316126, -182958574084, 0, 40219782562, 0, 0, -121179058951, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v395 (x : Fin dimension → ℝ) : ℝ := v101 x*v47 x

theorem h395 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m395.Mem u ((D : ℝ)*v395 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h101 hu hx) (h47 hu hx) (by decide +kernel)

def m396 : Model dimension := ⟨-30363884249987303906558,![-2306269882, -3291642523, -2436546531, -17061868575, -20829730092, 16910426716, 20910797196, -23906617042, -22551121198, 0, 0, 0, 0, 0, 74845120972, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],6⟩

def v396 (x : Fin dimension → ℝ) : ℝ := v106 x*v50 x

theorem h396 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m396.Mem u ((D : ℝ)*v396 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h106 hu hx) (h50 hu hx) (by decide +kernel)

def m397 : Model dimension := ⟨114166831122051678213222,![-2306269882, -3291642523, -2436546531, 146332092630, 3449216412, 1782110590, -162047776888, -23906617042, 17668661364, 0, 0, -121179058951, 0, 0, 74845120972, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],17⟩

def v397 (x : Fin dimension → ℝ) : ℝ := v395 x+v396 x

theorem h397 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m397.Mem u ((D : ℝ)*v397 x) := by simpa only [v397,mul_add,mul_neg] using (round_mem (b := m397) hu (add_mem (h395 hu hx) (h396 hu hx)) (by decide +kernel))

def m398 : Model dimension := ⟨496267086776218976562602,![61342678575, -3291642523, -20808954668, 101820586091, 67636206992, 65332324048, -162047776888, -23906617042, 17668661364, 0, 0, -121179058951, 0, 0, 74845120972, 0, 0, -602170945954, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],22⟩

def v398 (x : Fin dimension → ℝ) : ℝ := v397 x+v322 x

theorem h398 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m398.Mem u ((D : ℝ)*v398 x) := by simpa only [v398,mul_add,mul_neg] using (round_mem (b := m398) hu (add_mem (h397 hu hx) (h322 hu hx)) (by decide +kernel))

def m399 : Model dimension := ⟨-65707352365141617702319,![-8121967190, 435824017, 2755172271, -87764437246, -19993079320, -1772490371, 104633282682, 3165312695, -20624327142, 0, 0, 16044495672, 0, 0, -9909733826, 0, 0, 79729362644, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v399 (x : Fin dimension → ℝ) : ℝ := v101 x*v398 x

theorem h399 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m399.Mem u ((D : ℝ)*v399 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h101 hu hx) (h398 hu hx) (by decide +kernel)

def m400 : Model dimension := ⟨28815134710011036486697,![0, 0, 0, 32575906034, 4840501289, -3016137200, -36476509128, 0, 8018630846, 0, 0, 0, 0, 0, -71027547906, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v400 (x : Fin dimension → ℝ) : ℝ := v101 x*v50 x

theorem h400 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m400.Mem u ((D : ℝ)*v400 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h101 hu hx) (h50 hu hx) (by decide +kernel)

def m401 : Model dimension := ⟨-43518086791065853382632,![-3305389129, -4717643626, -3492104058, -24453389143, -29853558738, 24236339839, 29969745628, -34263410660, -32320688665, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 108706412944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],7⟩

def v401 (x : Fin dimension → ℝ) : ℝ := v106 x*v56 x

theorem h401 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m401.Mem u ((D : ℝ)*v401 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h106 hu hx) (h56 hu hx) (by decide +kernel)

def m402 : Model dimension := ⟨-14702952081054816895935,![-3305389129, -4717643626, -3492104058, 8122516891, -25013057449, 21220202639, -6506763500, -34263410660, -24302057819, 0, 0, 0, 0, 0, -71027547906, 0, 0, 0, 0, 0, 108706412944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],12⟩

def v402 (x : Fin dimension → ℝ) : ℝ := v400 x+v401 x

theorem h402 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m402.Mem u ((D : ℝ)*v402 x) := by simpa only [v402,mul_add,mul_neg] using (round_mem (b := m402) hu (add_mem (h400 hu hx) (h401 hu hx)) (by decide +kernel))

def m403 : Model dimension := ⟨328343715863666067564437,![53838146797, -4717643626, -19986710644, -31839571010, 32613528553, 78275095043, -6506763500, -34263410660, -24302057819, 0, 0, 0, 0, 0, -71027547906, 0, 0, 0, 0, 0, 108706412944, 0, 0, -412865951864, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],17⟩

def v403 (x : Fin dimension → ℝ) : ℝ := v402 x+v328 x

theorem h403 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m403.Mem u ((D : ℝ)*v403 x) := by simpa only [v403,mul_add,mul_neg] using (round_mem (b := m403) hu (add_mem (h402 hu hx) (h328 hu hx)) (by decide +kernel))

def m404 : Model dimension := ⟨45810378135312831988566,![10990974448, 4307939247, 887511200, 21299214346, 35976304450, -14592067166, -32456206462, 31287800269, 30632550248, 0, 0, 0, 0, 0, -9909733826, 0, 0, 0, 0, 0, 15166673343, 0, 0, -57602885209, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v404 (x : Fin dimension → ℝ) : ℝ := v106 x*v403 x

theorem h404 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m404.Mem u ((D : ℝ)*v404 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h106 hu hx) (h403 hu hx) (by decide +kernel)

def m405 : Model dimension := ⟨-19896974229828785713753,![2869007258, 4743763264, 3642683471, -66465222900, 15983225130, -16364557537, 72177076220, 34453112964, 10008223106, 0, 0, 16044495672, 0, 0, -19819467652, 0, 0, 79729362644, 0, 0, 15166673343, 0, 0, -57602885209, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],21⟩

def v405 (x : Fin dimension → ℝ) : ℝ := v399 x+v404 x

theorem h405 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m405.Mem u ((D : ℝ)*v405 x) := by simpa only [v405,mul_add,mul_neg] using (round_mem (b := m405) hu (add_mem (h399 hu hx) (h404 hu hx)) (by decide +kernel))

def m406 : Model dimension := ⟨50243586476520553507952,![0, 0, 0, 56801065424, 8440152981, -5259095671, -63602362411, 0, 13981707058, 0, 0, 0, 0, 0, 0, 0, 0, -79181386427, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v406 (x : Fin dimension → ℝ) : ℝ := v101 x*v53 x

theorem h406 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m406.Mem u ((D : ℝ)*v406 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h101 hu hx) (h53 hu hx) (by decide +kernel)

def m407 : Model dimension := ⟨-47532776431112621760597,![-3610322375, -5152862092, -3814262384, -26709296405, -32607649779, 26472223574, 32734555301, -37424325350, -35302380728, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 57206983247, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],8⟩

def v407 (x : Fin dimension → ℝ) : ℝ := v106 x*v59 x

theorem h407 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m407.Mem u ((D : ℝ)*v407 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h106 hu hx) (h59 hu hx) (by decide +kernel)

def m408 : Model dimension := ⟨2710810045407931747355,![-3610322375, -5152862092, -3814262384, 30091769019, -24167496798, 21213127903, -30867807110, -37424325350, -21320673670, 0, 0, 0, 0, 0, 0, 0, 0, -79181386427, 0, 0, 0, 0, 0, 57206983247, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],13⟩

def v408 (x : Fin dimension → ℝ) : ℝ := v406 x+v407 x

theorem h408 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m408.Mem u ((D : ℝ)*v408 x) := by simpa only [v408,mul_add,mul_neg] using (round_mem (b := m408) hu (add_mem (h406 hu hx) (h407 hu hx)) (by decide +kernel))

def m409 : Model dimension := ⟨900263324437638661969354,![145900893283, -5152862092, -46971001681, -74465644964, 126607578419, 170492415303, -30867807110, -37424325350, -21320673670, 0, 0, 0, 0, 0, 0, 0, 0, -79181386427, 0, 0, 0, 0, 0, 57206983247, 0, 0, -870805929145, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],23⟩

def v409 (x : Fin dimension → ℝ) : ℝ := v408 x+v335 x

theorem h409 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m409.Mem u ((D : ℝ)*v409 x) := by simpa only [v409,mul_add,mul_neg] using (round_mem (b := m409) hu (add_mem (h408 hu hx) (h335 hu hx)) (by decide +kernel))

def m410 : Model dimension := ⟨-906493613061675271374284,![-297911196225, 5188522567, 90882716721, 180579963531, -279760811305, -322438665673, 31081428328, 37683321071, 21468223778, 0, 0, 0, 0, 0, 0, 0, 0, 79729362644, 0, 0, 0, 0, 0, -57602885210, 0, 0, 876832357332, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],36⟩

def v410 (x : Fin dimension → ℝ) : ℝ := v111 x*v409 x

theorem h410 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m410.Mem u ((D : ℝ)*v410 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h409 hu hx) (by decide +kernel)

def m411 : Model dimension := ⟨-926390587291504057088037,![-295042188967, 9932285831, 94525400192, 114114740631, -263777586175, -338803223210, 103258504548, 72136434035, 31476446884, 0, 0, 16044495672, 0, 0, -19819467652, 0, 0, 159458725288, 0, 0, 15166673343, 0, 0, -115205770419, 0, 0, 876832357332, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],57⟩

def v411 (x : Fin dimension → ℝ) : ℝ := v405 x+v410 x

theorem h411 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m411.Mem u ((D : ℝ)*v411 x) := by simpa only [v411,mul_add,mul_neg] using (round_mem (b := m411) hu (add_mem (h405 hu hx) (h410 hu hx)) (by decide +kernel))

def m412 : Model dimension := ⟨-3712339759744972780388543,![-1196187841476, -6059504040, 339571368114, 561055202140, -1608457192294, -1381191512678, 308457525737, 376637577938, -416773097481, 17365096089, 0, 0, -22490594090, 0, 0, 180816298646, 0, 0, 16154148156, 0, 0, -157195118302, 0, 0, 1101712282132, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],126⟩

def v412 (x : Fin dimension → ℝ) : ℝ := v377 x*v12 x

theorem h412 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m412.Mem u ((D : ℝ)*v412 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h377 hu hx) (h12 hu hx) (by decide +kernel)

def m413 : Model dimension := ⟨115918873904101089613301,![39210875727, 27759149, -11292142997, 99607902790, 39077837394, 27241228936, -142239508620, 201609787, 31419923162, 0, -1543132880, 0, 0, 1810027521, 0, 0, -15095890813, 0, 0, -1295289910, 0, 0, 11211578026, 0, 0, -87669892497, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14⟩

def v413 (x : Fin dimension → ℝ) : ℝ := v394 x*v24 x

theorem h413 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m413.Mem u ((D : ℝ)*v413 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h394 hu hx) (h24 hu hx) (by decide +kernel)

def m414 : Model dimension := ⟨-3596420885840871690775242,![-1156976965749, -6031744891, 328279225117, 660663104930, -1569379354900, -1353950283742, 166218017117, 376839187725, -385353174319, 17365096089, -1543132880, 0, -22490594090, 1810027521, 0, 180816298646, -15095890813, 0, 16154148156, -1295289910, 0, -157195118302, 11211578026, 0, 1101712282132, -87669892497, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],140⟩

def v414 (x : Fin dimension → ℝ) : ℝ := v412 x+v413 x

theorem h414 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m414.Mem u ((D : ℝ)*v414 x) := by simpa only [v414,mul_add,mul_neg] using (round_mem (b := m414) hu (add_mem (h412 hu hx) (h413 hu hx)) (by decide +kernel))

def m415 : Model dimension := ⟨187544080917305156241847,![59730114836, -2010751667, -19136290400, 58792692915, 63702976210, 68589361745, 83676845139, -45215603420, -6372281176, 0, 0, -3248144180, 0, 0, 4012372207, 0, 0, -32281783179, 0, 0, -3070432549, 0, 0, 23322948901, 0, 0, -177511214849, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],18⟩

def v415 (x : Fin dimension → ℝ) : ℝ := v411 x*v36 x

theorem h415 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m415.Mem u ((D : ℝ)*v415 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h411 hu hx) (h36 hu hx) (by decide +kernel)

def m416 : Model dimension := ⟨-3408876804923566534533395,![-1097246850913, -8042496558, 309142934717, 719455797845, -1505676378690, -1285360921997, 249894862256, 331623584305, -391725455495, 17365096089, -1543132880, -3248144180, -22490594090, 1810027521, 4012372207, 180816298646, -15095890813, -32281783179, 16154148156, -1295289910, -3070432549, -157195118302, 11211578026, 23322948901, 1101712282132, -87669892497, -177511214849, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],158⟩

def v416 (x : Fin dimension → ℝ) : ℝ := v414 x+v415 x

theorem h416 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m416.Mem u ((D : ℝ)*v416 x) := by simpa only [v416,mul_add,mul_neg] using (round_mem (b := m416) hu (add_mem (h414 hu hx) (h415 hu hx)) (by decide +kernel))

def m417 : Model dimension := ⟨2071957697066887190377851,![667624938902, 455282456669, 183921694371, -313140154131, 712275026183, 634390124442, -172158526975, -313632477748, 164507555337, -9691931997, 0, 0, 12552611709, 0, 0, -100918489681, 0, 0, -9016069050, 0, 0, 87734867061, 0, 0, -614895562003, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],78⟩

def v417 (x : Fin dimension → ℝ) : ℝ := v377 x*v16 x

theorem h417 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m417.Mem u ((D : ℝ)*v417 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h377 hu hx) (h16 hu hx) (by decide +kernel)

def m418 : Model dimension := ⟨-997648264733260912462956,![-488126166545, -238907316, 115713718986, 270586131706, -336320871245, -338875687845, 79248710854, -1735141550, -163179170728, 0, 13280872979, 0, 0, -15577884380, 0, 0, 129921804505, 0, 0, 11147828545, 0, 0, -96491718614, 0, 0, 754525239703, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],49⟩

def v418 (x : Fin dimension → ℝ) : ℝ := v394 x*v28 x

theorem h418 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m418.Mem u ((D : ℝ)*v418 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h394 hu hx) (h28 hu hx) (by decide +kernel)

def m419 : Model dimension := ⟨1074309432333626277914895,![179498772357, 455043549353, 299635413357, -42554022425, 375954154938, 295514436597, -92909816121, -315367619298, 1328384609, -9691931997, 13280872979, 0, 12552611709, -15577884380, 0, -100918489681, 129921804505, 0, -9016069050, 11147828545, 0, 87734867061, -96491718614, 0, -614895562003, 754525239703, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],127⟩

def v419 (x : Fin dimension → ℝ) : ℝ := v417 x+v418 x

theorem h419 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m419.Mem u ((D : ℝ)*v419 x) := by simpa only [v419,mul_add,mul_neg] using (round_mem (b := m419) hu (add_mem (h417 hu hx) (h418 hu hx)) (by decide +kernel))

def m420 : Model dimension := ⟨-687695372885516067766703,![-313172182413, -6638382350, 70169841127, 84711762173, -195812250224, -251506666968, 40828879405, 215245675906, 23366177478, 0, 0, 11910446398, 0, 0, -14712753329, 0, 0, 118372346450, 0, 0, 11258805112, 0, 0, -85521675559, 0, 0, 650906392191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],50⟩

def v420 (x : Fin dimension → ℝ) : ℝ := v411 x*v40 x

theorem h420 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m420.Mem u ((D : ℝ)*v420 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h411 hu hx) (h40 hu hx) (by decide +kernel)

def m421 : Model dimension := ⟨386614059448110210148192,![-133673410056, 448405167003, 369805254484, 42157739748, 180141904714, 44007769629, -52080936716, -100121943392, 24694562087, -9691931997, 13280872979, 11910446398, 12552611709, -15577884380, -14712753329, -100918489681, 129921804505, 118372346450, -9016069050, 11147828545, 11258805112, 87734867061, -96491718614, -85521675559, -614895562003, 754525239703, 650906392191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],177⟩

def v421 (x : Fin dimension → ℝ) : ℝ := v419 x+v420 x

theorem h421 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m421.Mem u ((D : ℝ)*v421 x) := by simpa only [v421,mul_add,mul_neg] using (round_mem (b := m421) hu (add_mem (h419 hu hx) (h420 hu hx)) (by decide +kernel))

def m422 : Model dimension := ⟨889619073031736584345927,![286652512317, -439010171551, 333745733590, -134450357766, 566202750775, 179264569509, -73918260686, 10546270555, 24169890402, -4161343434, 0, 0, 5389609454, 0, 0, -43330524252, 0, 0, -3871153838, 0, 0, 37669982943, 0, 0, -264012542657, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],39⟩

def v422 (x : Fin dimension → ℝ) : ℝ := v377 x*v20 x

theorem h422 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m422.Mem u ((D : ℝ)*v422 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h377 hu hx) (h20 hu hx) (by decide +kernel)

def m423 : Model dimension := ⟨881557915349030673987570,![445043868043, 211107103, -128263924612, -341793821282, 297185227122, 446061850059, 34221550077, 1533233527, -6371437166, 0, -11735457386, 0, 0, 13765179338, 0, 0, -114803582773, 0, 0, -9850622549, 0, 0, 85263555621, 0, 0, -666725659638, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],45⟩

def v423 (x : Fin dimension → ℝ) : ℝ := v394 x*v32 x

theorem h423 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m423.Mem u ((D : ℝ)*v423 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h394 hu hx) (h32 hu hx) (by decide +kernel)

def m424 : Model dimension := ⟨1771176988380767258333497,![731696380360, -438799064448, 205481808978, -476244179048, 863387977897, 625326419568, -39696710609, 12079504082, 17798453236, -4161343434, -11735457386, 0, 5389609454, 13765179338, 0, -43330524252, -114803582773, 0, -3871153838, -9850622549, 0, 37669982943, 85263555621, 0, -264012542657, -666725659638, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],84⟩

def v424 (x : Fin dimension → ℝ) : ℝ := v422 x+v423 x

theorem h424 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m424.Mem u ((D : ℝ)*v424 x) := by simpa only [v424,mul_add,mul_neg] using (round_mem (b := m424) hu (add_mem (h422 hu hx) (h423 hu hx)) (by decide +kernel))

def m425 : Model dimension := ⟨-693026531245747925338344,![-325376784534, 39484191862, 70713812412, 116551743569, -321821315344, -253456399252, 77246988700, 53964778293, 23547316973, 0, 0, 12002778670, 0, 0, -14826809670, 0, 0, 119289993637, 0, 0, 11346085724, 0, 0, -86184657474, 0, 0, 655952354678, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],49⟩

def v425 (x : Fin dimension → ℝ) : ℝ := v411 x*v44 x

theorem h425 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m425.Mem u ((D : ℝ)*v425 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h411 hu hx) (h44 hu hx) (by decide +kernel)

def m426 : Model dimension := ⟨1078150457135019332995153,![406319595826, -399314872586, 276195621390, -359692435479, 541566662553, 371870020316, 37550278091, 66044282375, 41345770209, -4161343434, -11735457386, 12002778670, 5389609454, 13765179338, -14826809670, -43330524252, -114803582773, 119289993637, -3871153838, -9850622549, 11346085724, 37669982943, 85263555621, -86184657474, -264012542657, -666725659638, 655952354678, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],133⟩

def v426 (x : Fin dimension → ℝ) : ℝ := v424 x+v425 x

theorem h426 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m426.Mem u ((D : ℝ)*v426 x) := by simpa only [v426,mul_add,mul_neg] using (round_mem (b := m426) hu (add_mem (h424 hu hx) (h425 hu hx)) (by decide +kernel))

def m427 : Model dimension := ⟨3408876804923566534533395,![1097246850913, 8042496558, -309142934717, -719455797845, 1505676378690, 1285360921997, -249894862256, -331623584305, 391725455495, -17365096089, 1543132880, 3248144180, 22490594090, -1810027521, -4012372207, -180816298646, 15095890813, 32281783179, -16154148156, 1295289910, 3070432549, 157195118302, -11211578026, -23322948901, -1101712282132, 87669892497, 177511214849, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],158⟩

def v427 (x : Fin dimension → ℝ) : ℝ := -(v416 x)

theorem h427 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m427.Mem u ((D : ℝ)*v427 x) := by simpa only [v427,mul_add,mul_neg] using (round_mem (b := m427) hu (neg_mem (h416 hu hx)) (by decide +kernel))

def m428 : Model dimension := ⟨-386614059448110210148192,![133673410056, -448405167003, -369805254484, -42157739748, -180141904714, -44007769629, 52080936716, 100121943392, -24694562087, 9691931997, -13280872979, -11910446398, -12552611709, 15577884380, 14712753329, 100918489681, -129921804505, -118372346450, 9016069050, -11147828545, -11258805112, -87734867061, 96491718614, 85521675559, 614895562003, -754525239703, -650906392191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],177⟩

def v428 (x : Fin dimension → ℝ) : ℝ := -(v421 x)

theorem h428 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m428.Mem u ((D : ℝ)*v428 x) := by simpa only [v428,mul_add,mul_neg] using (round_mem (b := m428) hu (neg_mem (h421 hu hx)) (by decide +kernel))

def m429 : Model dimension := ⟨-1078150457135019332995153,![-406319595826, 399314872586, -276195621390, 359692435479, -541566662553, -371870020316, -37550278091, -66044282375, -41345770209, 4161343434, 11735457386, -12002778670, -5389609454, -13765179338, 14826809670, 43330524252, 114803582773, -119289993637, 3871153838, 9850622549, -11346085724, -37669982943, -85263555621, 86184657474, 264012542657, 666725659638, -655952354678, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],133⟩

def v429 (x : Fin dimension → ℝ) : ℝ := -(v426 x)

theorem h429 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m429.Mem u ((D : ℝ)*v429 x) := by simpa only [v429,mul_add,mul_neg] using (round_mem (b := m429) hu (neg_mem (h426 hu hx)) (by decide +kernel))

def m430 : Model dimension := ⟨3182847822839398419922944,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -776059486208, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v430 (x : Fin dimension → ℝ) : ℝ := -(v54 x)

theorem h430 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m430.Mem u ((D : ℝ)*v430 x) := by simpa only [v430,mul_add,mul_neg] using (round_mem (b := m430) hu (neg_mem (h54 hu hx)) (by decide +kernel))

def m431 : Model dimension := ⟨311913826208771794796544,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -779148066816, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v431 (x : Fin dimension → ℝ) : ℝ := -(v56 x)

theorem h431 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m431.Mem u ((D : ℝ)*v431 x) := by simpa only [v431,mul_add,mul_neg] using (round_mem (b := m431) hu (neg_mem (h56 hu hx)) (by decide +kernel))

def m432 : Model dimension := ⟨3403569231103201590405596,![0, 0, 0, 0, 304633287941, 224210414274, 0, -385659772821, 289637447742, 0, 0, 0, 0, 0, 0, 0, 0, 0, -829876995629, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],7⟩

def v432 (x : Fin dimension → ℝ) : ℝ := v430 x*v12 x

theorem h432 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m432.Mem u ((D : ℝ)*v432 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h430 hu hx) (h12 hu hx) (by decide +kernel)

def m433 : Model dimension := ⟨87673623503267121239697,![0, 0, 0, 99116236992, 0, -9176971752, -110984305998, 0, 24397679515, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -66542122114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v433 (x : Fin dimension → ℝ) : ℝ := v55 x*v24 x

theorem h433 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m433.Mem u ((D : ℝ)*v433 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h55 hu hx) (h24 hu hx) (by decide +kernel)

def m434 : Model dimension := ⟨3491242854606468711645293,![0, 0, 0, 99116236992, 304633287941, 215033442522, -110984305998, -385659772821, 314035127257, 0, 0, 0, 0, 0, 0, 0, 0, 0, -829876995629, -66542122114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v434 (x : Fin dimension → ℝ) : ℝ := v432 x+v433 x

theorem h434 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m434.Mem u ((D : ℝ)*v434 x) := by simpa only [v434,mul_add,mul_neg] using (round_mem (b := m434) hu (add_mem (h432 hu hx) (h433 hu hx)) (by decide +kernel))

def m435 : Model dimension := ⟨-63145710528810591706327,![0, 0, 0, -27573801515, -3468748489, 0, -35212249582, 10306954341, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 157735419697, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v435 (x : Fin dimension → ℝ) : ℝ := v431 x*v36 x

theorem h435 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m435.Mem u ((D : ℝ)*v435 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h431 hu hx) (h36 hu hx) (by decide +kernel)

def m436 : Model dimension := ⟨3428097144077658119938966,![0, 0, 0, 71542435477, 301164539452, 215033442522, -146196555580, -375352818480, 314035127257, 0, 0, 0, 0, 0, 0, 0, 0, 0, -829876995629, -66542122114, 157735419697, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],13⟩

def v436 (x : Fin dimension → ℝ) : ℝ := v434 x+v435 x

theorem h436 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m436.Mem u ((D : ℝ)*v436 x) := by simpa only [v436,mul_add,mul_neg] using (round_mem (b := m436) hu (add_mem (h434 hu hx) (h435 hu hx)) (by decide +kernel))

def m437 : Model dimension := ⟨-1899624474665207224402395,![0, -414314065615, -342384691035, 0, 0, 0, 0, 310066076719, -99214253090, 0, 0, 0, 0, 0, 0, 0, 0, 0, 463176901898, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v437 (x : Fin dimension → ℝ) : ℝ := v430 x*v16 x

theorem h437 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m437.Mem u ((D : ℝ)*v437 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h430 hu hx) (h16 hu hx) (by decide +kernel)

def m438 : Model dimension := ⟨-754557350369646540275438,![-113949823778, 0, 14013865716, 0, 0, 0, 89230121375, 0, -128871833693, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 572690455170, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v438 (x : Fin dimension → ℝ) : ℝ := v55 x*v28 x

theorem h438 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m438.Mem u ((D : ℝ)*v438 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h55 hu hx) (h28 hu hx) (by decide +kernel)

def m439 : Model dimension := ⟨-2654181825034853764677833,![-113949823778, -414314065615, -328370825319, 0, 0, 0, 89230121375, 310066076719, -228086086783, 0, 0, 0, 0, 0, 0, 0, 0, 0, 463176901898, 572690455170, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],15⟩

def v439 (x : Fin dimension → ℝ) : ℝ := v437 x+v438 x

theorem h439 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m439.Mem u ((D : ℝ)*v439 x) := by simpa only [v439,mul_add,mul_neg] using (round_mem (b := m439) hu (add_mem (h437 hu hx) (h438 hu hx)) (by decide +kernel))

def m440 : Model dimension := ⟨231545633089742180751991,![31700455131, 4717643626, 0, 0, 0, 0, 12061827879, -54442722920, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -578391585248, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v440 (x : Fin dimension → ℝ) : ℝ := v431 x*v40 x

theorem h440 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m440.Mem u ((D : ℝ)*v440 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h431 hu hx) (h40 hu hx) (by decide +kernel)

def m441 : Model dimension := ⟨-2422636191945111583925842,![-82249368647, -409596421989, -328370825319, 0, 0, 0, 101291949254, 255623353799, -228086086783, 0, 0, 0, 0, 0, 0, 0, 0, 0, 463176901898, 572690455170, -578391585248, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],18⟩

def v441 (x : Fin dimension → ℝ) : ℝ := v439 x+v440 x

theorem h441 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m441.Mem u ((D : ℝ)*v441 x) := by simpa only [v441,mul_add,mul_neg] using (round_mem (b := m441) hu (add_mem (h439 hu hx) (h440 hu hx)) (by decide +kernel))

def m442 : Model dimension := ⟨-815625804837803264381168,![0, 403827207883, -380592826012, 0, -238722398724, 85373167801, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 198870375925, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],7⟩

def v442 (x : Fin dimension → ℝ) : ℝ := v430 x*v20 x

theorem h442 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m442.Mem u ((D : ℝ)*v442 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h430 hu hx) (h20 hu hx) (by decide +kernel)

def m443 : Model dimension := ⟨666754033778631496417955,![111065597318, 0, -32059327504, -77671307714, 0, 110893307564, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -506049899195, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v443 (x : Fin dimension → ℝ) : ℝ := v55 x*v32 x

theorem h443 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m443.Mem u ((D : ℝ)*v443 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h55 hu hx) (h32 hu hx) (by decide +kernel)

def m444 : Model dimension := ⟨-148871771059171767963213,![111065597318, 403827207883, -412652153516, -77671307714, -238722398724, 196266475365, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 198870375925, -506049899195, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v444 (x : Fin dimension → ℝ) : ℝ := v442 x+v443 x

theorem h444 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m444.Mem u ((D : ℝ)*v444 x) := by simpa only [v444,mul_add,mul_neg] using (round_mem (b := m444) hu (add_mem (h442 hu hx) (h443 hu hx)) (by decide +kernel))

def m445 : Model dimension := ⟨233340623264595450847950,![35238041069, -10792488319, 0, -10499346301, 41915895947, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -582875397786, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v445 (x : Fin dimension → ℝ) : ℝ := v431 x*v44 x

theorem h445 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m445.Mem u ((D : ℝ)*v445 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h431 hu hx) (h44 hu hx) (by decide +kernel)

def m446 : Model dimension := ⟨84468852205423682884737,![146303638387, 393034719564, -412652153516, -88170654015, -196806502777, 196266475365, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 198870375925, -506049899195, -582875397786, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14⟩

def v446 (x : Fin dimension → ℝ) : ℝ := v444 x+v445 x

theorem h446 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m446.Mem u ((D : ℝ)*v446 x) := by simpa only [v446,mul_add,mul_neg] using (round_mem (b := m446) hu (add_mem (h444 hu hx) (h445 hu hx)) (by decide +kernel))

def m447 : Model dimension := ⟨6836973949001224654472361,![1097246850913, 8042496558, -309142934717, -647913362368, 1806840918142, 1500394364519, -396091417836, -706976402785, 705760582752, -17365096089, 1543132880, 3248144180, 22490594090, -1810027521, -4012372207, -180816298646, 15095890813, 32281783179, -846031143785, -65246832204, 160805852246, 157195118302, -11211578026, -23322948901, -1101712282132, 87669892497, 177511214849, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],171⟩

def v447 (x : Fin dimension → ℝ) : ℝ := v427 x+v436 x

theorem h447 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m447.Mem u ((D : ℝ)*v447 x) := by simpa only [v447,mul_add,mul_neg] using (round_mem (b := m447) hu (add_mem (h427 hu hx) (h436 hu hx)) (by decide +kernel))

def m448 : Model dimension := ⟨-2809250251393221794074034,![51424041409, -858001588992, -698176079803, -42157739748, -180141904714, -44007769629, 153372885970, 355745297191, -252780648870, 9691931997, -13280872979, -11910446398, -12552611709, 15577884380, 14712753329, 100918489681, -129921804505, -118372346450, 472192970948, 561542626625, -589650390360, -87734867061, 96491718614, 85521675559, 614895562003, -754525239703, -650906392191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],195⟩

def v448 (x : Fin dimension → ℝ) : ℝ := v428 x+v441 x

theorem h448 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m448.Mem u ((D : ℝ)*v448 x) := by simpa only [v448,mul_add,mul_neg] using (round_mem (b := m448) hu (add_mem (h428 hu hx) (h441 hu hx)) (by decide +kernel))

def m449 : Model dimension := ⟨-993681604929595650110416,![-260015957439, 792349592150, -688847774906, 271521781464, -738373165330, -175603544951, -37550278091, -66044282375, -41345770209, 4161343434, 11735457386, -12002778670, -5389609454, -13765179338, 14826809670, 43330524252, 114803582773, -119289993637, 202741529763, -496199276646, -594221483510, -37669982943, -85263555621, 86184657474, 264012542657, 666725659638, -655952354678, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],147⟩

def v449 (x : Fin dimension → ℝ) : ℝ := v429 x+v446 x

theorem h449 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m449.Mem u ((D : ℝ)*v449 x) := by simpa only [v449,mul_add,mul_neg] using (round_mem (b := m449) hu (add_mem (h429 hu hx) (h446 hu hx)) (by decide +kernel))

def m450 : Model dimension := ⟨-6836973949001224654472361,![-1097246850913, -8042496558, 309142934717, 647913362368, -1806840918142, -1500394364519, 396091417836, 706976402785, -705760582752, 17365096089, -1543132880, -3248144180, -22490594090, 1810027521, 4012372207, 180816298646, -15095890813, -32281783179, 846031143785, 65246832204, -160805852246, -157195118302, 11211578026, 23322948901, 1101712282132, -87669892497, -177511214849, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],171⟩

def v450 (x : Fin dimension → ℝ) : ℝ := -(v447 x)

theorem h450 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m450.Mem u ((D : ℝ)*v450 x) := by simpa only [v450,mul_add,mul_neg] using (round_mem (b := m450) hu (neg_mem (h447 hu hx)) (by decide +kernel))

def m451 : Model dimension := ⟨2809250251393221794074034,![-51424041409, 858001588992, 698176079803, 42157739748, 180141904714, 44007769629, -153372885970, -355745297191, 252780648870, -9691931997, 13280872979, 11910446398, 12552611709, -15577884380, -14712753329, -100918489681, 129921804505, 118372346450, -472192970948, -561542626625, 589650390360, 87734867061, -96491718614, -85521675559, -614895562003, 754525239703, 650906392191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],195⟩

def v451 (x : Fin dimension → ℝ) : ℝ := -(v448 x)

theorem h451 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m451.Mem u ((D : ℝ)*v451 x) := by simpa only [v451,mul_add,mul_neg] using (round_mem (b := m451) hu (neg_mem (h448 hu hx)) (by decide +kernel))

def m452 : Model dimension := ⟨-7311098570184105527639588,![-2205826538515, -8600220730, 330581114518, 692844304007, -1932140176592, -1604442429498, 423559226670, 756003197630, -754703063949, 18569315919, -1650144739, -3473393704, -24050252571, 1935547761, 4290618763, 193355392657, -16142747736, -34520432666, 904700987863, 69771513713, -171957278937, -168096150904, 11989068949, 24940328811, 1178112883087, -93749549211, -189821110736, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],192⟩

def v452 (x : Fin dimension → ℝ) : ℝ := v450 x*v0 x

theorem h452 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m452.Mem u ((D : ℝ)*v452 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h450 hu hx) (h0 hu hx) (by decide +kernel)

def m453 : Model dimension := ⟨568721513033316507201959,![-10410592158, 173699000876, 141342963758, 377548782422, 36469010391, 8909197504, -31049729273, -72019217075, 51174434538, -1962092991, 2688659784, 2411222387, 2541226194, -3153680584, -2978538252, -20430545878, 26302151329, 23964009593, -95593584355, -113682065914, 119372370617, 17761574041, -19534363725, -17313522246, -124483154965, 152750626518, 131773403963, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],48⟩

def v453 (x : Fin dimension → ℝ) : ℝ := v451 x*v3 x

theorem h453 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m453.Mem u ((D : ℝ)*v453 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h451 hu hx) (h3 hu hx) (by decide +kernel)

def m454 : Model dimension := ⟨-6742377057150789020437629,![-2216237130673, 165098780146, 471924078276, 1070393086429, -1895671166201, -1595533231994, 392509497397, 683983980555, -703528629411, 16607222928, 1038515045, -1062171317, -21509026377, -1218132823, 1312080511, 172924846779, 10159403593, -10556423073, 809107403508, -43910552201, -52584908320, -150334576863, -7545294776, 7626806565, 1053629728122, 59001077307, -58047706773, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],240⟩

def v454 (x : Fin dimension → ℝ) : ℝ := v452 x+v453 x

theorem h454 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m454.Mem u ((D : ℝ)*v454 x) := by simpa only [v454,mul_add,mul_neg] using (round_mem (b := m454) hu (add_mem (h452 hu hx) (h453 hu hx)) (by decide +kernel))

def m455 : Model dimension := ⟨-87934646498480638122564,![-23009796285, 70118014607, -60958747024, 24027990205, -65341436286, -15539822386, -153274415709, -5844508538, -3658843708, 368253032, 1038515045, -1062171317, -476946941, -1218132824, 1312080510, 3834482106, 10159403593, -10556423073, 17941365385, -43910552201, -52584908320, -3333559379, -7545294776, 7626806566, 23363469239, 59001077308, -58047706773, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],22⟩

def v455 (x : Fin dimension → ℝ) : ℝ := v449 x*v6 x

theorem h455 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m455.Mem u ((D : ℝ)*v455 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h449 hu hx) (h6 hu hx) (by decide +kernel)

def m456 : Model dimension := ⟨-6830311703649269658560193,![-2239246926958, 235216794753, 410965331252, 1094421076634, -1961012602487, -1611073054380, 239235081688, 678139472017, -707187473119, 16975475960, 2077030090, -2124342634, -21985973318, -2436265647, 2624161021, 176759328885, 20318807186, -21112846146, 827048768893, -87821104402, -105169816640, -153668136242, -15090589552, 15253613131, 1076993197361, 118002154615, -116095413546, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],262⟩

def v456 (x : Fin dimension → ℝ) : ℝ := v454 x+v455 x

theorem h456 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m456.Mem u ((D : ℝ)*v456 x) := by simpa only [v456,mul_add,mul_neg] using (round_mem (b := m456) hu (add_mem (h454 hu hx) (h455 hu hx)) (by decide +kernel))

def m457 : Model dimension := ⟨-1752019791770737382891220,![-281176762351, -1170595762864, 79219921584, 166032084178, -463014935084, -384485978988, 101501045430, 181167378907, -180855816982, 4449920719, -395438006, -832358428, -5763363480, 463831523, 1028196914, 46335372383, -3868421860, -8272420440, 216801075947, 16719932272, -41207563151, -40282288698, 2873041019, 5976659906, 282321058634, -22465989770, -45488422802, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],53⟩

def v457 (x : Fin dimension → ℝ) : ℝ := v450 x*v1 x

theorem h457 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m457.Mem u ((D : ℝ)*v457 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h450 hu hx) (h1 hu hx) (by decide +kernel)

def m458 : Model dimension := ⟨2101581108262780448412199,![-38469977490, 641865184275, 522300802083, 31537919905, 487796377943, 32921914743, -114737218414, -266130650183, 189103493338, -7250468760, 9935331229, 8910124375, 9390523900, -11653709919, -11006511232, -75496439409, 97193623019, 88553551581, -353244367143, -420086240097, 441113467996, 65633860515, -72184801921, -63978186925, -459999210116, 564455227398, 486938668564, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],153⟩

def v458 (x : Fin dimension → ℝ) : ℝ := v451 x*v4 x

theorem h458 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m458.Mem u ((D : ℝ)*v458 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h451 hu hx) (h4 hu hx) (by decide +kernel)

def m459 : Model dimension := ⟨349561316492043065520979,![-319646739841, -528730578589, 601520723667, 197570004083, 24781442859, -351564064245, -13236172984, -84963271276, 8247676356, -2800548041, 9539893223, 8077765947, 3627160420, -11189878396, -9978314318, -29161067026, 93325201159, 80281131141, -136443291196, -403366307825, 399905904845, 25351571817, -69311760902, -58001527019, -177678151482, 541989237628, 441450245762, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],206⟩

def v459 (x : Fin dimension → ℝ) : ℝ := v457 x+v458 x

theorem h459 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m459.Mem u ((D : ℝ)*v459 x) := by simpa only [v459,mul_add,mul_neg] using (round_mem (b := m459) hu (add_mem (h457 hu hx) (h458 hu hx)) (by decide +kernel))

def m460 : Model dimension := ⟨668739102126570528068343,![174988484293, -533244403636, 463588578280, -182731804074, 496918736512, 118179662780, 25271011490, -117746383676, 27825344768, -2800548041, -7897861042, 8077765947, 3627160420, 9263846312, -9978314318, -29161067025, -77261815539, 80281131141, -136443291196, 333937809751, 399905904845, 25351571817, 57381633460, -58001527019, -177678151483, -448700586565, 441450245762, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],107⟩

def v460 (x : Fin dimension → ℝ) : ℝ := v449 x*v7 x

theorem h460 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m460.Mem u ((D : ℝ)*v460 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h449 hu hx) (h7 hu hx) (by decide +kernel)

def m461 : Model dimension := ⟨1018300418618613593589322,![-144658255548, -1061974982225, 1065109301947, 14838200009, 521700179371, -233384401465, 12034838506, -202709654952, 36073021124, -5601096082, 1642032181, 16155531894, 7254320840, -1926032084, -19956628636, -58322134051, 16063385620, 160562262282, -272886582392, -69428498074, 799811809690, 50703143634, -11930127442, -116003054038, -355356302965, 93288651063, 882900491524, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],313⟩

def v461 (x : Fin dimension → ℝ) : ℝ := v459 x+v460 x

theorem h461 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m461.Mem u ((D : ℝ)*v461 x) := by simpa only [v461,mul_add,mul_neg] using (round_mem (b := m461) hu (add_mem (h459 hu hx) (h460 hu hx)) (by decide +kernel))

def m462 : Model dimension := ⟨-4080522779937689740901777,![-654871702564, -4800016887, -908324482319, 386695233050, -1078379935509, -895482918171, 236399913979, 421945927827, -421220287891, 10364039807, -920990619, -1938595410, -13423099489, 1080281801, 2394710922, 107916898779, -9009706166, -19266791511, 504938205192, 38941377737, -95974030051, -93819029575, 6691425165, 13919875225, 657536813466, -52324170915, -105944320000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],110⟩

def v462 (x : Fin dimension → ℝ) : ℝ := v450 x*v2 x

theorem h462 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m462.Mem u ((D : ℝ)*v462 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h450 hu hx) (h2 hu hx) (by decide +kernel)

def m463 : Model dimension := ⟨2085414538600753044546998,![-38174044315, 636927588398, 518282964148, 31295312100, 133726266258, 326718446135, -113854593791, -264083420277, 187648800590, -7194693988, 9858902952, 8841582578, 9318286594, -11564062885, -10921842823, -74915677409, 96445953813, 87872346770, -350527008461, -416854695315, 437720169692, 65128967140, -71629514940, -63486029943, -456460631831, 560113113397, 483192856482, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],153⟩

def v463 (x : Fin dimension → ℝ) : ℝ := v451 x*v5 x

theorem h463 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m463.Mem u ((D : ℝ)*v463 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h451 hu hx) (h5 hu hx) (by decide +kernel)

def m464 : Model dimension := ⟨-1995108241336936696354779,![-693045746879, 632127571511, -390041518171, 417990545150, -944653669251, -568764472036, 122545320188, 157862507550, -233571487301, 3169345819, 8937912333, 6902987168, -4104812895, -10483781084, -8527131901, 33001221370, 87436247647, 68605555259, 154411196731, -377913317578, 341746139641, -28690062435, -64938089775, -49566154718, 201076181635, 507788942482, 377248536482, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],263⟩

def v464 (x : Fin dimension → ℝ) : ℝ := v462 x+v463 x

theorem h464 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m464.Mem u ((D : ℝ)*v464 x) := by simpa only [v464,mul_add,mul_neg] using (round_mem (b := m464) hu (add_mem (h462 hu hx) (h463 hu hx)) (by decide +kernel))

def m465 : Model dimension := ⟨-756803827836660844622141,![-198032318312, 603466141820, -524637499838, 206795338198, -562356830519, -133742472781, -28598893302, -50300383403, -152362895561, 3169345819, 8937912332, -9141508504, -4104812895, -10483781085, 11292335751, 33001221371, 87436247648, -90853170029, 154411196730, -377913317578, -452568600518, -28690062435, -64938089775, 65639615701, 201076181635, 507788942482, -499583820850, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],122⟩

def v465 (x : Fin dimension → ℝ) : ℝ := v449 x*v8 x

theorem h465 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m465.Mem u ((D : ℝ)*v465 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h449 hu hx) (h8 hu hx) (by decide +kernel)

def m466 : Model dimension := ⟨-2751912069173597540976920,![-891078065191, 1235593713331, -914679018009, 624785883348, -1507010499770, -702506944817, 93946426886, 107562124147, -385934382862, 6338691638, 17875824665, -2238521336, -8209625790, -20967562169, 2765203850, 66002442741, 174872495295, -22247614770, 308822393461, -755826635156, -110822460877, -57380124870, -129876179550, 16073460983, 402152363270, 1015577884964, -122335284368, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],385⟩

def v466 (x : Fin dimension → ℝ) : ℝ := v464 x+v465 x

theorem h466 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m466.Mem u ((D : ℝ)*v466 x) := by simpa only [v466,mul_add,mul_neg] using (round_mem (b := m466) hu (add_mem (h464 hu hx) (h465 hu hx)) (by decide +kernel))

def m467 : Model dimension := ⟨6830311703649269658560193,![2239246926958, -235216794753, -410965331252, -1094421076634, 1961012602487, 1611073054380, -239235081688, -678139472017, 707187473119, -16975475960, -2077030090, 2124342634, 21985973318, 2436265647, -2624161021, -176759328885, -20318807186, 21112846146, -827048768893, 87821104402, 105169816640, 153668136242, 15090589552, -15253613131, -1076993197361, -118002154615, 116095413546, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],262⟩

def v467 (x : Fin dimension → ℝ) : ℝ := -(v456 x)

theorem h467 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m467.Mem u ((D : ℝ)*v467 x) := by simpa only [v467,mul_add,mul_neg] using (round_mem (b := m467) hu (neg_mem (h456 hu hx)) (by decide +kernel))

def m468 : Model dimension := ⟨2751912069173597540976920,![891078065191, -1235593713331, 914679018009, -624785883348, 1507010499770, 702506944817, -93946426886, -107562124147, 385934382862, -6338691638, -17875824665, 2238521336, 8209625790, 20967562169, -2765203850, -66002442741, -174872495295, 22247614770, -308822393461, 755826635156, 110822460877, 57380124870, 129876179550, -16073460983, -402152363270, -1015577884964, 122335284368, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],385⟩

def v468 (x : Fin dimension → ℝ) : ℝ := -(v466 x)

theorem h468 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m468.Mem u ((D : ℝ)*v468 x) := by simpa only [v468,mul_add,mul_neg] using (round_mem (b := m468) hu (neg_mem (h466 hu hx)) (by decide +kernel))

def m469 : Model dimension := ⟨7303974317140255395884465,![2394532307435, -251528407835, -439464603511, -1170316053307, 2750738632476, 2203946303466, -255825351495, -1552782720497, 1377783613087, -18152676746, -2221066196, 2271659730, 23510637789, 2605213713, -2806139095, -189017083628, -21727858446, 22576961741, -884402239475, 93911247229, 112463043124, 164324582709, 16137078848, -16311407647, -1151679600370, -126185267096, 124146298979, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],303⟩

def v469 (x : Fin dimension → ℝ) : ℝ := v467 x*v12 x

theorem h469 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m469.Mem u ((D : ℝ)*v469 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h467 hu hx) (h12 hu hx) (by decide +kernel)

def m470 : Model dimension := ⟨-90113258508819641469487,![12801356593, 93978185959, -94255553775, -103187366398, -46167223609, 30085402269, 113007583287, 17938544662, -28268815531, 495662194, -145309643, -1429664169, -641962310, 170441870, 1766037608, 5161146403, -1421509797, -14208762349, 24148766605, 6143990595, -70778374483, -4486913101, 1055742135, 10265549346, 31446824342, -8255465848, -78131206445, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],39⟩

def v470 (x : Fin dimension → ℝ) : ℝ := v461 x*v24 x

theorem h470 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m470.Mem u ((D : ℝ)*v470 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h461 hu hx) (h24 hu hx) (by decide +kernel)

def m471 : Model dimension := ⟨7213861058631435754414978,![2407333664028, -157550221876, -533720157286, -1273503419705, 2704571408867, 2234031705735, -142817768208, -1534844175835, 1349514797556, -17657014552, -2366375839, 841995561, 22868675479, 2775655583, -1040101487, -183855937225, -23149368243, 8368199392, -860253472870, 100055237824, 41684668641, 159837669608, 17192820983, -6045858301, -1120232776028, -134440732944, 46015092534, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],342⟩

def v471 (x : Fin dimension → ℝ) : ℝ := v469 x+v470 x

theorem h471 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m471.Mem u ((D : ℝ)*v471 x) := by simpa only [v471,mul_add,mul_neg] using (round_mem (b := m471) hu (add_mem (h469 hu hx) (h470 hu hx)) (by decide +kernel))

def m472 : Model dimension := ⟨-557113626647850383720503,![-180395201608, 250141021004, -185173120410, -116789079510, -335691882874, -142219730113, -291646900799, 112710357311, -78130877106, 1283242850, 3618889433, -453179720, -1662006010, -4244799364, 559804495, 13361931384, 35402239463, -4503940910, 62519862294, -153014088839, -22435565360, -11616377508, -26292914739, 3254008092, 81414142580, 205599693745, -24766290575, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],93⟩

def v472 (x : Fin dimension → ℝ) : ℝ := v468 x*v36 x

theorem h472 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m472.Mem u ((D : ℝ)*v472 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h468 hu hx) (h36 hu hx) (by decide +kernel)

def m473 : Model dimension := ⟨6656747431983585370694475,![2226938462420, 92590799128, -718893277696, -1390292499215, 2368879525993, 2091811975622, -434464669007, -1422133818524, 1271383920450, -16373771702, 1252513594, 388815841, 21206669469, -1469143781, -480296992, -170494005841, 12252871220, 3864258482, -797733610576, -52958851015, 19249103281, 148221292100, -9100093756, -2791850209, -1038818633448, 71158960801, 21248801959, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],435⟩

def v473 (x : Fin dimension → ℝ) : ℝ := v471 x+v472 x

theorem h473 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m473.Mem u ((D : ℝ)*v473 x) := by simpa only [v473,mul_add,mul_neg] using (round_mem (b := m473) hu (add_mem (h471 hu hx) (h472 hu hx)) (by decide +kernel))

def m474 : Model dimension := ⟨-4076546540723213288702711,![-1336453548531, -748722767733, -489471833891, 653185190899, -1170394483858, -961539468715, 142783080332, 1070129167520, -634983203300, 10131502163, 1239637398, -1267875024, -13121925816, -1454040566, 1566182481, 105495570623, 12126908220, -12600815842, 493608922129, -52414418973, -62768680379, -91714014879, -9006542206, 9103839845, 642783680097, 70427426458, -69289422946, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],185⟩

def v474 (x : Fin dimension → ℝ) : ℝ := v467 x*v16 x

theorem h474 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m474.Mem u ((D : ℝ)*v474 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h467 hu hx) (h16 hu hx) (by decide +kernel)

def m475 : Model dimension := ⟨775553910704467756847132,![6946584283, -808817157958, 796800485926, 11301010816, 397335213586, -177749298679, -82547142212, -154386920364, 159931654341, -4265884499, 1250598012, 12304311882, 5525006957, -1466896888, -15199288049, -44419071540, 12234131803, 122286790958, -207834792448, -52877856290, 609149486233, 38616326392, -9086176165, -88349784178, -270645052697, 71050131016, 672431157294, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],251⟩

def v475 (x : Fin dimension → ℝ) : ℝ := v461 x*v28 x

theorem h475 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m475.Mem u ((D : ℝ)*v475 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h461 hu hx) (h28 hu hx) (by decide +kernel)

def m476 : Model dimension := ⟨-3300992630018745531855579,![-1329506964248, -1557539925691, 307328652035, 664486201715, -773059270272, -1139288767394, 60235938120, 915742247156, -475051548959, 5865617664, 2490235410, 11036436858, -7596918859, -2920937454, -13633105568, 61076499083, 24361040023, 109685975116, 285774129681, -105292275263, 546380805854, -53097688487, -18092718371, -79245944333, 372138627400, 141477557474, 603141734348, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],436⟩

def v476 (x : Fin dimension → ℝ) : ℝ := v474 x+v475 x

theorem h476 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m476.Mem u ((D : ℝ)*v476 x) := by simpa only [v476,mul_add,mul_neg] using (round_mem (b := m476) hu (add_mem (h474 hu hx) (h475 hu hx)) (by decide +kernel))

def m477 : Model dimension := ⟨2042850200034459251820517,![941164113748, -875606546469, 679001424442, -463802597864, 1118711871428, 521497931864, 36677453401, -560177561017, 286493940000, -4705454664, -13269912364, 1661740508, 6094321063, 15565028058, -2052717200, -48996152481, -129814580922, 16515260350, -229250743628, 561079189308, 82267776252, 42595474209, 96412084654, -11931948463, -298533170792, -753902535146, 90814188048, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],301⟩

def v477 (x : Fin dimension → ℝ) : ℝ := v468 x*v40 x

theorem h477 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m477.Mem u ((D : ℝ)*v477 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h468 hu hx) (h40 hu hx) (by decide +kernel)

def m478 : Model dimension := ⟨-1258142429984286280035062,![-388342850500, -2433146472160, 986330076477, 200683603851, 345652601156, -617790835530, 96913391521, 355564686139, -188557608959, 1160163000, -10779676954, 12698177366, -1502597796, 12644090604, -15685822768, 12080346602, -105453540899, 126201235466, 56523386053, 455786914045, 628648582106, -10502214278, 78319366283, -91177892796, 73605456608, -612424977672, 693955922396, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],737⟩

def v478 (x : Fin dimension → ℝ) : ℝ := v476 x+v477 x

theorem h478 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m478.Mem u ((D : ℝ)*v478 x) := by simpa only [v478,mul_add,mul_neg] using (round_mem (b := m478) hu (add_mem (h476 hu hx) (h477 hu hx)) (by decide +kernel))

def m479 : Model dimension := ⟨-1750312547337612911713918,![-573821834624, 926878932326, -711430087396, 280452639003, -1014814736963, -229639445586, 61305571899, 173777724680, -181221467076, 4350077985, 532252697, -544376850, -5634051070, -624309185, 672458617, 45295747051, 5206828723, -5410306458, 211936716838, -22504738821, -26950461070, -39378476219, -3867063377, 3908839247, 275986629678, 30238832545, -29750217535, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],89⟩

def v479 (x : Fin dimension → ℝ) : ℝ := v467 x*v20 x

theorem h479 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m479.Mem u ((D : ℝ)*v479 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h467 hu hx) (h20 hu hx) (by decide +kernel)

def m480 : Model dimension := ⟨-685307350225499703905504,![-16802393667, 714699952752, -683857901875, 69846635082, -351099696121, 43086616978, -8099341939, 136421839725, -24276830363, 3769489086, -1105073417, -10872532851, -4882095010, 1296202888, 13430637992, 39250290401, -10810519208, -108057009993, 183650303262, 46724777065, -538266411322, -34122775928, 8028872301, 78069049298, 239151709965, -62782453093, -594184373586, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],222⟩

def v480 (x : Fin dimension → ℝ) : ℝ := v461 x*v32 x

theorem h480 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m480.Mem u ((D : ℝ)*v480 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h461 hu hx) (h32 hu hx) (by decide +kernel)

def m481 : Model dimension := ⟨-2435619897563112615619422,![-590624228291, 1641578885078, -1395287989271, 350299274085, -1365914433084, -186552828608, 53206229960, 310199564405, -205498297439, 8119567071, -572820720, -11416909701, -10516146080, 671893703, 14103096609, 84546037452, -5603690485, -113467316451, 395587020100, 24220038244, -565216872392, -73501252147, 4161808924, 81977888545, 515138339643, -32543620548, -623934591121, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],311⟩

def v481 (x : Fin dimension → ℝ) : ℝ := v479 x+v480 x

theorem h481 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m481.Mem u ((D : ℝ)*v481 x) := by simpa only [v481,mul_add,mul_neg] using (round_mem (b := m481) hu (add_mem (h479 hu hx) (h480 hu hx)) (by decide +kernel))

def m482 : Model dimension := ⟨2058686802041708857796903,![977503002434, -1019557837168, 684265185495, -560030337075, 1497194385082, 525540692901, -70280686398, -80466497408, 288714900942, -4741932333, -13372783500, 1674622668, 6141565515, 15685691411, -2068630293, -49375980903, -130820930704, 16643290103, -231027943340, 565428792532, 82905533259, 42925683234, 97159491299, -12024447423, -300847462369, -759746945275, 91518198628, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],304⟩

def v482 (x : Fin dimension → ℝ) : ℝ := v468 x*v44 x

theorem h482 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m482.Mem u ((D : ℝ)*v482 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h468 hu hx) (h44 hu hx) (by decide +kernel)

def m483 : Model dimension := ⟨-376933095521403757822519,![386878774143, 622021047910, -711022803776, -209731062990, 131279951998, 338987864293, -17074456438, 229733066997, 83216603503, 3377634738, -13945604220, -9742287033, -4374580565, 16357585114, 12034466316, 35170056549, -136424621189, -96824026348, 164559076760, 589648830776, -482311339133, -30575568913, 101321300223, 69953441122, 214290877274, -792290565823, -532416392493, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],615⟩

def v483 (x : Fin dimension → ℝ) : ℝ := v481 x+v482 x

theorem h483 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m483.Mem u ((D : ℝ)*v483 x) := by simpa only [v483,mul_add,mul_neg] using (round_mem (b := m483) hu (add_mem (h481 hu hx) (h482 hu hx)) (by decide +kernel))

def m484 : Model dimension := ⟨-6656747431983585370694475,![-2226938462420, -92590799128, 718893277696, 1390292499215, -2368879525993, -2091811975622, 434464669007, 1422133818524, -1271383920450, 16373771702, -1252513594, -388815841, -21206669469, 1469143781, 480296992, 170494005841, -12252871220, -3864258482, 797733610576, 52958851015, -19249103281, -148221292100, 9100093756, 2791850209, 1038818633448, -71158960801, -21248801959, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],435⟩

def v484 (x : Fin dimension → ℝ) : ℝ := -(v473 x)

theorem h484 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m484.Mem u ((D : ℝ)*v484 x) := by simpa only [v484,mul_add,mul_neg] using (round_mem (b := m484) hu (neg_mem (h473 hu hx)) (by decide +kernel))

def m485 : Model dimension := ⟨1258142429984286280035062,![388342850500, 2433146472160, -986330076477, -200683603851, -345652601156, 617790835530, -96913391521, -355564686139, 188557608959, -1160163000, 10779676954, -12698177366, 1502597796, -12644090604, 15685822768, -12080346602, 105453540899, -126201235466, -56523386053, -455786914045, -628648582106, 10502214278, -78319366283, 91177892796, -73605456608, 612424977672, -693955922396, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],737⟩

def v485 (x : Fin dimension → ℝ) : ℝ := -(v478 x)

theorem h485 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m485.Mem u ((D : ℝ)*v485 x) := by simpa only [v485,mul_add,mul_neg] using (round_mem (b := m485) hu (neg_mem (h478 hu hx)) (by decide +kernel))

def m486 : Model dimension := ⟨-13302936996166951823518928,![-5514856087848, -276008906328, 1473405007829, 3428845489841, -5310565232650, -4697272562321, 1013697108163, 3577797980462, -3078006794307, 90733642804, -4774167622, -14297842391, -354555854412, 24676801532, 59950535950, -72015536922, -22198150699, 39431841134, 1754152393757, -21139205912, -201036427143, 234835832585, 4202586875, -54042114112, 2179606942905, 13401416471, -205056064510, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1269⟩

def v486 (x : Fin dimension → ℝ) : ℝ := v359 x+v484 x

theorem h486 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m486.Mem u ((D : ℝ)*v486 x) := by simpa only [v486,mul_add,mul_neg] using (round_mem (b := m486) hu (add_mem (h359 hu hx) (h484 hu hx)) (by decide +kernel))

def m487 : Model dimension := ⟨4301163430756243709103855,![1578266389262, 3325941985186, -638190114329, -1063038732083, 574800439539, 1725783112930, -223397076305, -1290451094123, 623110054698, -42662427677, 41088563774, 38304089157, 187553836167, -212379290784, -202382419937, 123270819040, 191046943254, -284961390543, -590326698163, 181933203682, 37937645826, -203292376000, -36169291178, 299579320851, -710310411292, -115338421066, -19962889183, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1573⟩

def v487 (x : Fin dimension → ℝ) : ℝ := v360 x+v485 x

theorem h487 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m487.Mem u ((D : ℝ)*v487 x) := by simpa only [v487,mul_add,mul_neg] using (round_mem (b := m487) hu (add_mem (h360 hu hx) (h485 hu hx)) (by decide +kernel))

def m488 : Model dimension := ⟨-839219655965175645292685,![19417629289, 1327886118733, -1385239235051, 35658617652, -238687244534, 298848344658, 64729569694, 923664183656, -242720109771, 21197113525, 12836419091, -61139933793, -84257838051, -160135626889, 231793219647, -22944536564, -60791210080, 63166870655, 393753721213, 1153161280437, -1154065082919, 61219618552, 138566623705, -140063558390, 487667535679, -1435368499538, -1211634360662, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1193⟩

def v488 (x : Fin dimension → ℝ) : ℝ := v358 x+v483 x

theorem h488 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m488.Mem u ((D : ℝ)*v488 x) := by simpa only [v488,mul_add,mul_neg] using (round_mem (b := m488) hu (add_mem (h358 hu hx) (h483 hu hx)) (by decide +kernel))

def m489 : Model dimension := ⟨6065744328920172202248,![682623065, -974279343, 721183098, 8604644099, 6165303675, -5334356446, -10169492947, 5604854282, 7549777099, -20779487342, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],15⟩

def v489 (x : Fin dimension → ℝ) : ℝ := v188 x*v45 x

theorem h489 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m489.Mem u ((D : ℝ)*v489 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h188 hu hx) (h45 hu hx) (by decide +kernel)

def m490 : Model dimension := ⟨-149386664498372784502800,![-39371281583, 23994473457, -14986785461, -43030805781, -151838604085, 115737504492, 79013540567, -138035901411, -169878159123, 0, 0, 0, 109904429133, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],47⟩

def v490 (x : Fin dimension → ℝ) : ℝ := v193 x*v48 x

theorem h490 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m490.Mem u ((D : ℝ)*v490 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h193 hu hx) (h48 hu hx) (by decide +kernel)

def m491 : Model dimension := ⟨-143320920169452612300552,![-38688658518, 23020194114, -14265602363, -34426161682, -145673300410, 110403148046, 68844047620, -132431047129, -162328382024, -20779487342, 0, 0, 109904429133, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],62⟩

def v491 (x : Fin dimension → ℝ) : ℝ := v489 x+v490 x

theorem h491 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m491.Mem u ((D : ℝ)*v491 x) := by simpa only [v491,mul_add,mul_neg] using (round_mem (b := m491) hu (add_mem (h489 hu hx) (h490 hu hx)) (by decide +kernel))

def m492 : Model dimension := ⟨805069005779785973866414,![261440881392, -20123509283, -56499788005, -136884107107, 127342888532, 149891894059, -51450750531, -213977136232, 121074323402, 0, 0, 0, 0, 0, 0, -622908406252, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],41⟩

def v492 (x : Fin dimension → ℝ) : ℝ := v198 x*v51 x

theorem h492 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m492.Mem u ((D : ℝ)*v492 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h198 hu hx) (h51 hu hx) (by decide +kernel)

def m493 : Model dimension := ⟨661748085610333361565862,![222752222874, 2896684831, -70765390368, -171310268789, -18330411878, 260295042105, 17393297089, -346408183361, -41254058622, -20779487342, 0, 0, 109904429133, 0, 0, -622908406252, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],103⟩

def v493 (x : Fin dimension → ℝ) : ℝ := v491 x+v492 x

theorem h493 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m493.Mem u ((D : ℝ)*v493 x) := by simpa only [v493,mul_add,mul_neg] using (round_mem (b := m493) hu (add_mem (h491 hu hx) (h492 hu hx)) (by decide +kernel))

def m494 : Model dimension := ⟨-158734056481759627111398,![-79873132581, -694830168, 24606912702, -119867499517, -22267959325, -72222534484, 196766158233, 121592011056, -34276621319, 4984392685, 0, 0, -26362865630, 0, 0, 149417550713, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],54⟩

def v494 (x : Fin dimension → ℝ) : ℝ := v135 x*v493 x

theorem h494 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m494.Mem u ((D : ℝ)*v494 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h135 hu hx) (h493 hu hx) (by decide +kernel)

def m495 : Model dimension := ⟨17357554297526962426292,![1953373942, -2787968908, 2063716192, 24622794673, 17642450374, -15264636398, -29100719786, 16038684991, 21604218513, 0, 0, 0, -12770029391, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],34⟩

def v495 (x : Fin dimension → ℝ) : ℝ := v188 x*v48 x

theorem h495 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m495.Mem u ((D : ℝ)*v495 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h188 hu hx) (h48 hu hx) (by decide +kernel)

def m496 : Model dimension := ⟨-614486738407872522331560,![-161949732850, 98698808115, -61646606465, -177002810688, -624572540674, 476074366381, 325014103477, -567796537435, -698776402009, 0, 0, 0, 0, 0, 0, 0, 0, 0, 149827540943, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],181⟩

def v496 (x : Fin dimension → ℝ) : ℝ := v193 x*v54 x

theorem h496 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m496.Mem u ((D : ℝ)*v496 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h193 hu hx) (h54 hu hx) (by decide +kernel)

def m497 : Model dimension := ⟨-597129184110345559905268,![-159996358908, 95910839207, -59582890273, -152380016015, -606930090300, 460809729983, 295913383691, -551757852444, -677172183496, 0, 0, 0, -12770029391, 0, 0, 0, 0, 0, 149827540943, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],215⟩

def v497 (x : Fin dimension → ℝ) : ℝ := v495 x+v496 x

theorem h497 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m497.Mem u ((D : ℝ)*v497 x) := by simpa only [v497,mul_add,mul_neg] using (round_mem (b := m497) hu (add_mem (h495 hu hx) (h496 hu hx)) (by decide +kernel))

def m498 : Model dimension := ⟨150515360863877946598842,![48878876624, -3762282785, -10563176472, -25591794778, 23807972588, 28023725125, -9619210561, -40005074901, 22636004302, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -513912284162, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v498 (x : Fin dimension → ℝ) : ℝ := v198 x*v57 x

theorem h498 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m498.Mem u ((D : ℝ)*v498 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h198 hu hx) (h57 hu hx) (by decide +kernel)

def m499 : Model dimension := ⟨-446613823246467613306426,![-111117482284, 92148556422, -70146066745, -177971810793, -583122117712, 488833455108, 286294173130, -591762927345, -654536179194, 0, 0, 0, -12770029391, 0, 0, 0, 0, 0, 149827540943, 0, 0, -513912284162, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],226⟩

def v499 (x : Fin dimension → ℝ) : ℝ := v497 x+v498 x

theorem h499 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m499.Mem u ((D : ℝ)*v499 x) := by simpa only [v499,mul_add,mul_neg] using (round_mem (b := m499) hu (add_mem (h497 hu hx) (h498 hu hx)) (by decide +kernel))

def m500 : Model dimension := ⟨-475390335897849233764444,![-266852742851, 84576015817, -42113747350, -152060351095, -690085160401, 436389858613, 379230939193, -504392290441, -772896735364, 0, 0, 0, -13592836239, 0, 0, 0, 0, 0, 159481326614, 0, 0, -547025015065, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],274⟩

def v500 (x : Fin dimension → ℝ) : ℝ := v140 x*v499 x

theorem h500 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m500.Mem u ((D : ℝ)*v500 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h140 hu hx) (h499 hu hx) (by decide +kernel)

def m501 : Model dimension := ⟨-634124392379608860875842,![-346725875432, 83881185649, -17506834648, -271927850612, -712353119726, 364167324129, 575997097426, -382800279385, -807173356683, 4984392685, 0, 0, -39955701869, 0, 0, 149417550713, 0, 0, 159481326614, 0, 0, -547025015065, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],328⟩

def v501 (x : Fin dimension → ℝ) : ℝ := v494 x+v500 x

theorem h501 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m501.Mem u ((D : ℝ)*v501 x) := by simpa only [v501,mul_add,mul_neg] using (round_mem (b := m501) hu (add_mem (h494 hu hx) (h500 hu hx)) (by decide +kernel))

def m502 : Model dimension := ⟨18385584313817181358986,![2069065762, -2953091003, 2185943215, 26081120632, 18687353834, -16168709871, -30824258306, 16988602779, 22883764279, 0, 0, 0, 0, 0, 0, -14225532148, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],35⟩

def v502 (x : Fin dimension → ℝ) : ℝ := v188 x*v51 x

theorem h502 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m502.Mem u ((D : ℝ)*v502 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h188 hu hx) (h51 hu hx) (by decide +kernel)

def m503 : Model dimension := ⟨-29583424937299415639655,![-7796796035, 4751687219, -2967871625, -8521501013, -30068988833, 22919795338, 15647254420, -27335604164, -33641408259, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 101008198735, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],13⟩

def v503 (x : Fin dimension → ℝ) : ℝ := v193 x*v57 x

theorem h503 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m503.Mem u ((D : ℝ)*v503 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h193 hu hx) (h57 hu hx) (by decide +kernel)

def m504 : Model dimension := ⟨-11197840623482234280669,![-5727730273, 1798596216, -781928410, 17559619619, -11381634999, 6751085467, -15177003886, -10347001385, -10757643980, 0, 0, 0, 0, 0, 0, -14225532148, 0, 0, 0, 0, 0, 101008198735, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],48⟩

def v504 (x : Fin dimension → ℝ) : ℝ := v502 x+v503 x

theorem h504 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m504.Mem u ((D : ℝ)*v504 x) := by simpa only [v504,mul_add,mul_neg] using (round_mem (b := m504) hu (add_mem (h502 hu hx) (h503 hu hx)) (by decide +kernel))

def m505 : Model dimension := ⟨3156384076285296267843776,![1025015034725, -78896993678, -221515211605, -536673021650, 499265358254, 587671844494, -201719763799, -838926875389, 474688584069, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -998132295743, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],154⟩

def v505 (x : Fin dimension → ℝ) : ℝ := v198 x*v60 x

theorem h505 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m505.Mem u ((D : ℝ)*v505 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h198 hu hx) (h60 hu hx) (by decide +kernel)

def m506 : Model dimension := ⟨3145186235661814033563107,![1019287304452, -77098397462, -222297140015, -519113402031, 487883723255, 594422929961, -216896767685, -849273876774, 463930940089, 0, 0, 0, 0, 0, 0, -14225532148, 0, 0, 0, 0, 0, 101008198735, 0, 0, -998132295743, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],202⟩

def v506 (x : Fin dimension → ℝ) : ℝ := v504 x+v505 x

theorem h506 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m506.Mem u ((D : ℝ)*v506 x) := by simpa only [v506,mul_add,mul_neg] using (round_mem (b := m506) hu (add_mem (h504 hu hx) (h505 hu hx)) (by decide +kernel))

def m507 : Model dimension := ⟨596434372329601914253757,![359764729447, -110419719186, 79439527, 3881606638, 798935075162, -250167581110, -286065562073, 534721677753, 664359071998, 0, 0, 0, 0, 0, 0, -2697645132, 0, 0, 0, 0, 0, 19154592796, 0, 0, -189279859667, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],195⟩

def v507 (x : Fin dimension → ℝ) : ℝ := v145 x*v506 x

theorem h507 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m507.Mem u ((D : ℝ)*v507 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h145 hu hx) (h506 hu hx) (by decide +kernel)

def m508 : Model dimension := ⟨-37690020050006946622085,![13038854015, -26538533537, -17427395121, -268046243974, 86581955436, 113999743019, 289931535353, 151921398368, -142814284685, 4984392685, 0, 0, -39955701869, 0, 0, 146719905581, 0, 0, 159481326614, 0, 0, -527870422269, 0, 0, -189279859667, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],523⟩

def v508 (x : Fin dimension → ℝ) : ℝ := v501 x+v507 x

theorem h508 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m508.Mem u ((D : ℝ)*v508 x) := by simpa only [v508,mul_add,mul_neg] using (round_mem (b := m508) hu (add_mem (h501 hu hx) (h507 hu hx)) (by decide +kernel))

def m509 : Model dimension := ⟨-49637354821077325875027,![-5586058600, 7972747747, -5901604058, -70413744640, -50452071420, 43652242712, 83219255940, -45865787547, -61781529907, 0, -22313459313, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],89⟩

def v509 (x : Fin dimension → ℝ) : ℝ := v188 x*v46 x

theorem h509 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m509.Mem u ((D : ℝ)*v509 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h188 hu hx) (h46 hu hx) (by decide +kernel)

def m510 : Model dimension := ⟨-15274446166162615792827,![-4025623860, 2453380255, -1532364676, -4399801874, -15525151404, 11833896203, 8078954543, -14113856496, -17369654815, 0, 0, 0, 0, 106882200811, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],8⟩

def v510 (x : Fin dimension → ℝ) : ℝ := v193 x*v49 x

theorem h510 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m510.Mem u ((D : ℝ)*v510 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h193 hu hx) (h49 hu hx) (by decide +kernel)

def m511 : Model dimension := ⟨-64911800987239941667854,![-9611682460, 10426128002, -7433968734, -74813546514, -65977222824, 55486138915, 91298210483, -59979644043, -79151184722, 0, -22313459313, 0, 0, 106882200811, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],97⟩

def v511 (x : Fin dimension → ℝ) : ℝ := v509 x+v510 x

theorem h511 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m511.Mem u ((D : ℝ)*v511 x) := by simpa only [v511,mul_add,mul_neg] using (round_mem (b := m511) hu (add_mem (h509 hu hx) (h510 hu hx)) (by decide +kernel))

def m512 : Model dimension := ⟨142792496622445848585385,![46370927095, -3569242029, -10021185426, -24278693207, 22586397998, 26585842484, -9125653911, -37952435485, 21474562791, 0, 0, 0, 0, 0, 0, 0, -628421890890, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v512 (x : Fin dimension → ℝ) : ℝ := v198 x*v52 x

theorem h512 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m512.Mem u ((D : ℝ)*v512 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h198 hu hx) (h52 hu hx) (by decide +kernel)

def m513 : Model dimension := ⟨77880695635205906917531,![36759244635, 6856885973, -17455154160, -99092239721, -43390824826, 82071981399, 82172556572, -97932079528, -57676621931, 0, -22313459313, 0, 0, 106882200811, 0, 0, -628421890890, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],108⟩

def v513 (x : Fin dimension → ℝ) : ℝ := v511 x+v512 x

theorem h513 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m513.Mem u ((D : ℝ)*v513 x) := by simpa only [v513,mul_add,mul_neg] using (round_mem (b := m513) hu (add_mem (h511 hu hx) (h512 hu hx)) (by decide +kernel))

def m514 : Model dimension := ⟨-18681306389266967597750,![-11929338051, -1644766867, 5085229620, 4826080167, 7270019423, -20838304823, 3937497687, 28021946179, 8636333775, 0, 5352347801, 0, 0, -25637921241, 0, 0, 150740074799, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],33⟩

def v514 (x : Fin dimension → ℝ) : ℝ := v135 x*v513 x

theorem h514 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m514.Mem u ((D : ℝ)*v514 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h135 hu hx) (h513 hu hx) (by decide +kernel)

def m515 : Model dimension := ⟨1774770389205042333941,![199728036, -285063470, 211010280, 2517624669, 1803900364, -1560774301, -2975482311, 1639919007, 2208982132, 0, 0, 0, 0, -12418870254, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],7⟩

def v515 (x : Fin dimension → ℝ) : ℝ := v188 x*v49 x

theorem h515 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m515.Mem u ((D : ℝ)*v515 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h188 hu hx) (h49 hu hx) (by decide +kernel)

def m516 : Model dimension := ⟨-191272627610116614397193,![-50410446649, 30722193320, -19188873681, -55096051027, -194412057284, 148188706613, 101167849030, -176739266895, -217509655083, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 145171216096, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],59⟩

def v516 (x : Fin dimension → ℝ) : ℝ := v193 x*v55 x

theorem h516 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m516.Mem u ((D : ℝ)*v516 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h193 hu hx) (h55 hu hx) (by decide +kernel)

def m517 : Model dimension := ⟨-189497857220911572063252,![-50210718613, 30437129850, -18977863401, -52578426358, -192608156920, 146627932312, 98192366719, -175099347888, -215300672951, 0, 0, 0, 0, -12418870254, 0, 0, 0, 0, 0, 145171216096, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],66⟩

def v517 (x : Fin dimension → ℝ) : ℝ := v515 x+v516 x

theorem h517 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m517.Mem u ((D : ℝ)*v517 x) := by simpa only [v517,mul_add,mul_neg] using (round_mem (b := m517) hu (add_mem (h515 hu hx) (h516 hu hx)) (by decide +kernel))

def m518 : Model dimension := ⟨114507216328849171624136,![37185467765, -2862223007, -8036122868, -19469409395, 18112335192, 21319543313, -7317984147, -30434566543, 17220739641, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -442917285873, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v518 (x : Fin dimension → ℝ) : ℝ := v198 x*v58 x

theorem h518 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m518.Mem u ((D : ℝ)*v518 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h198 hu hx) (h58 hu hx) (by decide +kernel)

def m519 : Model dimension := ⟨-74990640892062400439116,![-13025250848, 27574906843, -27013986269, -72047835753, -174495821728, 167947475625, 90874382572, -205533914431, -198079933310, 0, 0, 0, 0, -12418870254, 0, 0, 0, 0, 0, 145171216096, 0, 0, -442917285873, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],75⟩

def v519 (x : Fin dimension → ℝ) : ℝ := v517 x+v518 x

theorem h519 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m519.Mem u ((D : ℝ)*v519 x) := by simpa only [v519,mul_add,mul_neg] using (round_mem (b := m519) hu (add_mem (h517 hu hx) (h518 hu hx)) (by decide +kernel))

def m520 : Model dimension := ⟨-79822486692712319087270,![-38811747270, 27083189790, -23288780799, -70413842758, -197390438188, 164674392581, 109237240469, -197704470287, -223635268115, 0, 0, 0, 0, -13219050988, 0, 0, 0, 0, 0, 154524982413, 0, 0, -471455620822, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],89⟩

def v520 (x : Fin dimension → ℝ) : ℝ := v140 x*v519 x

theorem h520 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m520.Mem u ((D : ℝ)*v520 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h140 hu hx) (h519 hu hx) (by decide +kernel)

def m521 : Model dimension := ⟨-98503793081979286685020,![-50741085321, 25438422923, -18203551179, -65587762591, -190120418765, 143836087758, 113174738156, -169682524108, -214998934340, 0, 5352347801, 0, 0, -38856972229, 0, 0, 150740074799, 0, 0, 154524982413, 0, 0, -471455620822, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],122⟩

def v521 (x : Fin dimension → ℝ) : ℝ := v514 x+v520 x

theorem h521 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m521.Mem u ((D : ℝ)*v521 x) := by simpa only [v521,mul_add,mul_neg] using (round_mem (b := m521) hu (add_mem (h514 hu hx) (h520 hu hx)) (by decide +kernel))

def m522 : Model dimension := ⟨3260991874217735558555,![366983530, -523780240, 387713708, 4625924365, 3314515762, -2867791994, -5467199418, 3013213759, 4058819567, 0, 0, 0, 0, 0, 0, 0, -14351445127, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v522 (x : Fin dimension → ℝ) : ℝ := v188 x*v52 x

theorem h522 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m522.Mem u ((D : ℝ)*v522 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h188 hu hx) (h52 hu hx) (by decide +kernel)

def m523 : Model dimension := ⟨-22506112463213596320774,![-5931550143, 3614929886, -2257860701, -6482882241, -22875513763, 17436638679, 11903924866, -20796043151, -25593294871, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 87054305985, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v523 (x : Fin dimension → ℝ) : ℝ := v193 x*v58 x

theorem h523 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m523.Mem u ((D : ℝ)*v523 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h193 hu hx) (h58 hu hx) (by decide +kernel)

def m524 : Model dimension := ⟨-19245120588995860762219,![-5564566613, 3091149646, -1870146993, -1856957876, -19560998001, 14568846685, 6436725448, -17782829392, -21534475304, 0, 0, 0, 0, 0, 0, 0, -14351445127, 0, 0, 0, 0, 0, 87054305985, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],19⟩

def v524 (x : Fin dimension → ℝ) : ℝ := v522 x+v523 x

theorem h524 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m524.Mem u ((D : ℝ)*v524 x) := by simpa only [v524,mul_add,mul_neg] using (round_mem (b := m524) hu (add_mem (h522 hu hx) (h523 hu hx)) (by decide +kernel))

def m525 : Model dimension := ⟨1284962927168814367797798,![417283286058, -32118940373, -90178770339, -218479411936, 203250764378, 239241016070, -82120049998, -341526857134, 193245567630, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -959790248457, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],66⟩

def v525 (x : Fin dimension → ℝ) : ℝ := v198 x*v61 x

theorem h525 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m525.Mem u ((D : ℝ)*v525 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h198 hu hx) (h61 hu hx) (by decide +kernel)

def m526 : Model dimension := ⟨1265717806579818507035579,![411718719445, -29027790727, -92048917332, -220336369812, 183689766377, 253809862755, -75683324550, -359309686526, 171711092326, 0, 0, 0, 0, 0, 0, 0, -14351445127, 0, 0, 0, 0, 0, 87054305985, 0, 0, -959790248457, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],85⟩

def v526 (x : Fin dimension → ℝ) : ℝ := v524 x+v525 x

theorem h526 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m526.Mem u ((D : ℝ)*v526 x) := by simpa only [v526,mul_add,mul_neg] using (round_mem (b := m526) hu (add_mem (h524 hu hx) (h525 hu hx)) (by decide +kernel))

def m527 : Model dimension := ⟨240023181124911613198190,![145069704865, -44057160343, -459153576, -605342745, 319116822652, -97907053944, -112921185956, 211862659112, 264515759184, 0, 0, 0, 0, 0, 0, 0, -2721522519, 0, 0, 0, 0, 0, 16508459741, 0, 0, -182008902340, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],82⟩

def v527 (x : Fin dimension → ℝ) : ℝ := v145 x*v526 x

theorem h527 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m527.Mem u ((D : ℝ)*v527 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h145 hu hx) (h526 hu hx) (by decide +kernel)

def m528 : Model dimension := ⟨141519388042932326513170,![94328619544, -18618737420, -18662704755, -66193105336, 128996403887, 45929033814, 253552200, 42180135004, 49516824844, 0, 5352347801, 0, 0, -38856972229, 0, 0, 148018552280, 0, 0, 154524982413, 0, 0, -454947161081, 0, 0, -182008902340, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],204⟩

def v528 (x : Fin dimension → ℝ) : ℝ := v521 x+v527 x

theorem h528 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m528.Mem u ((D : ℝ)*v528 x) := by simpa only [v528,mul_add,mul_neg] using (round_mem (b := m528) hu (add_mem (h521 hu hx) (h527 hu hx)) (by decide +kernel))

def m529 : Model dimension := ⟨24486967182777631816455,![2755699495, -3933094605, 2911363537, 34736320266, 24888880998, -21534407677, -41053500867, 22626387698, 30477899171, 0, 0, -20530636911, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],46⟩

def v529 (x : Fin dimension → ℝ) : ℝ := v188 x*v47 x

theorem h529 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m529.Mem u ((D : ℝ)*v529 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h188 hu hx) (h47 hu hx) (by decide +kernel)

def m530 : Model dimension := ⟨-42016396147713297912716,![-11073541065, 6748670007, -4215173537, -12102816462, -42706027082, 32552255278, 22223297057, -38823887900, -47779820605, 0, 0, 0, 0, 0, 103567851418, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],16⟩

def v530 (x : Fin dimension → ℝ) : ℝ := v193 x*v50 x

theorem h530 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m530.Mem u ((D : ℝ)*v530 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h193 hu hx) (h50 hu hx) (by decide +kernel)

def m531 : Model dimension := ⟨-17529428964935666096261,![-8317841570, 2815575402, -1303810000, 22633503804, -17817146084, 11017847601, -18830203810, -16197500202, -17301921434, 0, 0, -20530636911, 0, 0, 103567851418, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],62⟩

def v531 (x : Fin dimension → ℝ) : ℝ := v529 x+v530 x

theorem h531 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m531.Mem u ((D : ℝ)*v531 x) := by simpa only [v531,mul_add,mul_neg] using (round_mem (b := m531) hu (add_mem (h529 hu hx) (h530 hu hx)) (by decide +kernel))

def m532 : Model dimension := ⟨372744419193735062368445,![121046306327, -9317121546, -26159224257, -63376911338, 58959357128, 69399475811, -23821535776, -99070741505, 56057031176, 0, 0, 0, 0, 0, 0, 0, 0, -587426614307, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],21⟩

def v532 (x : Fin dimension → ℝ) : ℝ := v198 x*v53 x

theorem h532 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m532.Mem u ((D : ℝ)*v532 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h198 hu hx) (h53 hu hx) (by decide +kernel)

def m533 : Model dimension := ⟨355214990228799396272184,![112728464757, -6501546144, -27463034257, -40743407534, 41142211044, 80417323412, -42651739586, -115268241707, 38755109742, 0, 0, -20530636911, 0, 0, 103567851418, 0, 0, -587426614307, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],83⟩

def v533 (x : Fin dimension → ℝ) : ℝ := v531 x+v532 x

theorem h533 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m533.Mem u ((D : ℝ)*v533 x) := by simpa only [v533,mul_add,mul_neg] using (round_mem (b := m533) hu (add_mem (h531 hu hx) (h532 hu hx)) (by decide +kernel))

def m534 : Model dimension := ⟨-85205711279303587600004,![-41233544162, 1559531210, 10684500370, -76627315924, -24182070392, -24542376450, 118091132508, 48314979140, -33007132727, 0, 0, 4924700728, 0, 0, -24842905532, 0, 0, 140906504155, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],38⟩

def v534 (x : Fin dimension → ℝ) : ℝ := v135 x*v533 x

theorem h534 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m534.Mem u ((D : ℝ)*v534 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h135 hu hx) (h533 hu hx) (by decide +kernel)

def m535 : Model dimension := ⟨4881974438409663316568,![549404685, -784142323, 580439475, 6925391224, 4962104124, -4293321710, -8184849530, 4511030114, 6076388455, 0, 0, 0, 0, 0, -12033768948, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],12⟩

def v535 (x : Fin dimension → ℝ) : ℝ := v188 x*v50 x

theorem h535 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m535.Mem u ((D : ℝ)*v535 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h188 hu hx) (h50 hu hx) (by decide +kernel)

def m536 : Model dimension := ⟨-60218684775310221340064,![-15870806158, 9672320072, -6041265548, -17345982907, -61207076728, 46654501077, 31850844976, -55643122247, -68478932499, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 150423828271, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],21⟩

def v536 (x : Fin dimension → ℝ) : ℝ := v193 x*v56 x

theorem h536 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m536.Mem u ((D : ℝ)*v536 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h193 hu hx) (h56 hu hx) (by decide +kernel)

def m537 : Model dimension := ⟨-55336710336900558023496,![-15321401473, 8888177749, -5460826073, -10420591683, -56244972604, 42361179367, 23665995446, -51132092133, -62402544044, 0, 0, 0, 0, 0, -12033768948, 0, 0, 0, 0, 0, 150423828271, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],33⟩

def v537 (x : Fin dimension → ℝ) : ℝ := v535 x+v536 x

theorem h537 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m537.Mem u ((D : ℝ)*v537 x) := by simpa only [v537,mul_add,mul_neg] using (round_mem (b := m537) hu (add_mem (h535 hu hx) (h536 hu hx)) (by decide +kernel))

def m538 : Model dimension := ⟨334647069996029989891178,![108674441951, -8364839997, -23485550152, -56899303095, 52933256933, 62306315114, -21386791431, -88944949032, 50327571037, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -402756808338, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],19⟩

def v538 (x : Fin dimension → ℝ) : ℝ := v198 x*v59 x

theorem h538 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m538.Mem u ((D : ℝ)*v538 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h198 hu hx) (h59 hu hx) (by decide +kernel)

def m539 : Model dimension := ⟨279310359659129431867682,![93353040478, 523337752, -28946376225, -67319894778, -3311715671, 104667494481, 2279204015, -140077041165, -12074973007, 0, 0, 0, 0, 0, -12033768948, 0, 0, 0, 0, 0, 150423828271, 0, 0, -402756808338, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],52⟩

def v539 (x : Fin dimension → ℝ) : ℝ := v537 x+v538 x

theorem h539 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m539.Mem u ((D : ℝ)*v539 x) := by simpa only [v539,mul_add,mul_neg] using (round_mem (b := m539) hu (add_mem (h537 hu hx) (h538 hu hx)) (by decide +kernel))

def m540 : Model dimension := ⟨297307066612727872731301,![192286605731, 9006101259, -51169358731, -95033943945, 39871695637, 163907482904, -44159711656, -227589417002, 34794060155, 0, 0, 0, 0, 0, -12809136584, 0, 0, 0, 0, 0, 160116034316, 0, 0, -428707497249, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],75⟩

def v540 (x : Fin dimension → ℝ) : ℝ := v140 x*v539 x

theorem h540 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m540.Mem u ((D : ℝ)*v540 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h140 hu hx) (h539 hu hx) (by decide +kernel)

def m541 : Model dimension := ⟨212101355333424285131297,![151053061569, 10565632469, -40484858361, -171661259869, 15689625245, 139365106454, 73931420852, -179274437862, 1786927428, 0, 0, 4924700728, 0, 0, -37652042116, 0, 0, 140906504155, 0, 0, 160116034316, 0, 0, -428707497249, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],113⟩

def v541 (x : Fin dimension → ℝ) : ℝ := v534 x+v540 x

theorem h541 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m541.Mem u ((D : ℝ)*v541 x) := by simpa only [v541,mul_add,mul_neg] using (round_mem (b := m541) hu (add_mem (h534 hu hx) (h540 hu hx)) (by decide +kernel))

def m542 : Model dimension := ⟨8512467747970657880107,![957970944, -1367271852, 1012084838, 12075476875, 8652186087, -7486061849, -14271534709, 7865669688, 10595110933, 0, 0, 0, 0, 0, 0, 0, 0, -13415224618, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],17⟩

def v542 (x : Fin dimension → ℝ) : ℝ := v188 x*v53 x

theorem h542 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m542.Mem u ((D : ℝ)*v542 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h188 hu hx) (h53 hu hx) (by decide +kernel)

def m543 : Model dimension := ⟨-65774060659948434485917,![-17334941320, 10564624078, -6598592581, -18946208078, -66853635089, 50958535467, 34789192380, -60776387124, -74796343974, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 79160862646, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],22⟩

def v543 (x : Fin dimension → ℝ) : ℝ := v193 x*v59 x

theorem h543 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m543.Mem u ((D : ℝ)*v543 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h193 hu hx) (h59 hu hx) (by decide +kernel)

def m544 : Model dimension := ⟨-57261592911977776605810,![-16376970376, 9197352226, -5586507743, -6870731203, -58201449002, 43472473618, 20517657671, -52910717436, -64201233041, 0, 0, 0, 0, 0, 0, 0, 0, -13415224618, 0, 0, 0, 0, 0, 79160862646, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],39⟩

def v544 (x : Fin dimension → ℝ) : ℝ := v542 x+v543 x

theorem h544 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m544.Mem u ((D : ℝ)*v544 x) := by simpa only [v544,mul_add,mul_neg] using (round_mem (b := m544) hu (add_mem (h542 hu hx) (h543 hu hx)) (by decide +kernel))

def m545 : Model dimension := ⟨875575678692587100666875,![284337461161, -21885894466, -61447950267, -148872201168, 138495377728, 163019189571, -55956726059, -232716916110, 131677821558, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -849483991404, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],46⟩

def v545 (x : Fin dimension → ℝ) : ℝ := v198 x*v62 x

theorem h545 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m545.Mem u ((D : ℝ)*v545 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h198 hu hx) (h62 hu hx) (by decide +kernel)

def m546 : Model dimension := ⟨818314085780609324061065,![267960490785, -12688542240, -67034458010, -155742932371, 80293928726, 206491663189, -35439068388, -285627633546, 67476588517, 0, 0, 0, 0, 0, 0, 0, 0, -13415224618, 0, 0, 0, 0, 0, 79160862646, 0, 0, -849483991404, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],85⟩

def v546 (x : Fin dimension → ℝ) : ℝ := v544 x+v545 x

theorem h546 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m546.Mem u ((D : ℝ)*v546 x) := by simpa only [v546,mul_add,mul_neg] using (round_mem (b := m546) hu (add_mem (h544 hu hx) (h545 hu hx)) (by decide +kernel))

def m547 : Model dimension := ⟨155180206051718684000779,![94127392367, -27331211139, -1723437662, -2911732199, 199021597135, -55258922567, -70447488863, 126861370946, 162758834014, 0, 0, 0, 0, 0, 0, 0, 0, -2543983241, 0, 0, 0, 0, 0, 15011594191, 0, 0, -161091081181, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],62⟩

def v547 (x : Fin dimension → ℝ) : ℝ := v145 x*v546 x

theorem h547 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m547.Mem u ((D : ℝ)*v547 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h145 hu hx) (h546 hu hx) (by decide +kernel)

def m548 : Model dimension := ⟨367281561385142969132076,![245180453936, -16765578670, -42208296023, -174572992068, 214711222380, 84106183887, 3483931989, -52413066916, 164545761442, 0, 0, 4924700728, 0, 0, -37652042116, 0, 0, 138362520914, 0, 0, 160116034316, 0, 0, -413695903058, 0, 0, -161091081181, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],175⟩

def v548 (x : Fin dimension → ℝ) : ℝ := v541 x+v547 x

theorem h548 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m548.Mem u ((D : ℝ)*v548 x) := by simpa only [v548,mul_add,mul_neg] using (round_mem (b := m548) hu (add_mem (h541 hu hx) (h547 hu hx)) (by decide +kernel))

def m549 : Model dimension := ⟨-40303715321025963871318,![13943061310, -28378905060, -18635935211, -286634485619, 88978820391, 119250288990, 310037459464, 167023543440, -156147819183, 5330046085, 0, 0, -42726515705, 0, 0, 156894512091, 0, 0, 170540901234, 0, 0, -564476728781, 0, 0, -202405877468, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],564⟩

def v549 (x : Fin dimension → ℝ) : ℝ := v508 x*v12 x

theorem h549 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m549.Mem u ((D : ℝ)*v549 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h508 hu hx) (h12 hu hx) (by decide +kernel)

def m550 : Model dimension := ⟨-12523586326344274719370,![-8347496596, 1647642550, 1651533386, -8300408112, -11415380056, -2753565477, 15830922447, -3732679807, -7866975376, 0, -473649517, 0, 0, 3438600554, 0, 0, -13098721970, 0, 0, -13674500601, 0, 0, 40259996348, 0, 0, 16106656707, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],24⟩

def v550 (x : Fin dimension → ℝ) : ℝ := v528 x*v24 x

theorem h550 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m550.Mem u ((D : ℝ)*v550 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h528 hu hx) (h24 hu hx) (by decide +kernel)

def m551 : Model dimension := ⟨-52827301647370238590688,![5595564714, -26731262510, -16984401825, -294934893731, 77563440335, 116496723513, 325868381911, 163290863633, -164014794559, 5330046085, -473649517, 0, -42726515705, 3438600554, 0, 156894512091, -13098721970, 0, 170540901234, -13674500601, 0, -564476728781, 40259996348, 0, -202405877468, 16106656707, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],588⟩

def v551 (x : Fin dimension → ℝ) : ℝ := v549 x+v550 x

theorem h551 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m551.Mem u ((D : ℝ)*v551 x) := by simpa only [v551,mul_add,mul_neg] using (round_mem (b := m551) hu (add_mem (h549 hu hx) (h550 hu hx)) (by decide +kernel))

def m552 : Model dimension := ⟨-74354687766462312637956,![-49635805375, 3394124558, 8544901247, 2873186997, -47551915980, -17026961600, -42168074199, 22747355323, -33311633367, 0, 0, -996986028, 0, 0, 7622505809, 0, 0, -28010940714, 0, 0, -32414852771, 0, 0, 83751086186, 0, 0, 32612247122, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],40⟩

def v552 (x : Fin dimension → ℝ) : ℝ := v548 x*v36 x

theorem h552 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m552.Mem u ((D : ℝ)*v552 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h548 hu hx) (h36 hu hx) (by decide +kernel)

def m553 : Model dimension := ⟨-127181989413832551228644,![-44040240661, -23337137952, -8439500578, -292061706734, 30011524355, 99469761913, 283700307712, 186038218956, -197326427926, 5330046085, -473649517, -996986028, -42726515705, 3438600554, 7622505809, 156894512091, -13098721970, -28010940714, 170540901234, -13674500601, -32414852771, -564476728781, 40259996348, 83751086186, -202405877468, 16106656707, 32612247122, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],628⟩

def v553 (x : Fin dimension → ℝ) : ℝ := v551 x+v552 x

theorem h553 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m553.Mem u ((D : ℝ)*v553 x) := by simpa only [v553,mul_add,mul_neg] using (round_mem (b := m553) hu (add_mem (h551 hu hx) (h552 hu hx)) (by decide +kernel))

def m554 : Model dimension := ⟨22494598712465129814936,![-7782001398, 20745180714, 14455605399, 159978495277, -51674855590, -68038660344, -173040330921, -94343185703, 86410947999, -2974843556, 0, 0, 23846829443, 0, 0, -87567090567, 0, 0, -95183511167, 0, 0, 315049801124, 0, 0, 112968220285, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],318⟩

def v554 (x : Fin dimension → ℝ) : ℝ := v508 x*v16 x

theorem h554 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m554.Mem u ((D : ℝ)*v554 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h508 hu hx) (h16 hu hx) (by decide +kernel)

def m555 : Model dimension := ⟨107783432895068263425830,![88119152142, -14180328668, -16215601179, -50413729354, 98245727560, 34980287878, -12552812142, 32125066491, 56121280035, 0, 4076433823, 0, 0, -29594092489, 0, 0, 112733300486, 0, 0, 117688701900, 0, 0, -346495045557, 0, 0, -138620895575, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],162⟩

def v555 (x : Fin dimension → ℝ) : ℝ := v528 x*v28 x

theorem h555 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m555.Mem u ((D : ℝ)*v555 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h528 hu hx) (h28 hu hx) (by decide +kernel)

def m556 : Model dimension := ⟨130278031607533393240766,![80337150744, 6564852046, -1759995780, 109564765923, 46570871970, -33058372466, -185593143063, -62218119212, 142532228034, -2974843556, 4076433823, 0, 23846829443, -29594092489, 0, -87567090567, 112733300486, 0, -95183511167, 117688701900, 0, 315049801124, -346495045557, 0, 112968220285, -138620895575, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],480⟩

def v556 (x : Fin dimension → ℝ) : ℝ := v554 x+v555 x

theorem h556 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m556.Mem u ((D : ℝ)*v556 x) := by simpa only [v556,mul_add,mul_neg] using (round_mem (b := m556) hu (add_mem (h554 hu hx) (h555 hu hx)) (by decide +kernel))

def m557 : Model dimension := ⟨272647233009128879302252,![219334477463, -6890662836, -31332841968, -129592248154, 159388400706, 62435256018, 16789176287, -103015071283, 122148649095, 0, 0, 3655794813, 0, 0, -27950559406, 0, 0, 102711822334, 0, 0, 118860292229, 0, 0, -307102384477, 0, 0, -119584107029, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],136⟩

def v557 (x : Fin dimension → ℝ) : ℝ := v548 x*v40 x

theorem h557 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m557.Mem u ((D : ℝ)*v557 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h548 hu hx) (h40 hu hx) (by decide +kernel)

def m558 : Model dimension := ⟨402925264616662272543018,![299671628207, -325810790, -33092837748, -20027482231, 205959272676, 29376883552, -168803966776, -165233190495, 264680877129, -2974843556, 4076433823, 3655794813, 23846829443, -29594092489, -27950559406, -87567090567, 112733300486, 102711822334, -95183511167, 117688701900, 118860292229, 315049801124, -346495045557, -307102384477, 112968220285, -138620895575, -119584107029, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],616⟩

def v558 (x : Fin dimension → ℝ) : ℝ := v556 x+v557 x

theorem h558 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m558.Mem u ((D : ℝ)*v558 x) := by simpa only [v558,mul_add,mul_neg] using (round_mem (b := m558) hu (add_mem (h556 hu hx) (h557 hu hx)) (by decide +kernel))

def m559 : Model dimension := ⟨9658316906340827854513,![-3341292576, 2018713294, 8972714376, 68688622782, -19360342851, -30224143255, -74296873439, -38930863086, 36597104974, -1277283591, 0, 0, 10238912857, 0, 0, -37597946159, 0, 0, -40868144698, 0, 0, 135270286856, 0, 0, 48504215870, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],139⟩

def v559 (x : Fin dimension → ℝ) : ℝ := v508 x*v20 x

theorem h559 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m559.Mem u ((D : ℝ)*v559 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h508 hu hx) (h20 hu hx) (by decide +kernel)

def m560 : Model dimension := ⟨-95241320785079598487991,![-79347315019, 12530248807, 17139297344, 55642208729, -86813461057, -46750203152, -170638432, -28386865038, -33324393671, 0, -3602083650, 0, 0, 26150405312, 0, 0, -99615201951, 0, 0, -103993973001, 0, 0, 306175493747, 0, 0, 122490412750, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],142⟩

def v560 (x : Fin dimension → ℝ) : ℝ := v528 x*v32 x

theorem h560 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m560.Mem u ((D : ℝ)*v560 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h528 hu hx) (h32 hu hx) (by decide +kernel)

def m561 : Model dimension := ⟨-85583003878738770633478,![-82688607595, 14548962101, 26112011720, 124330831511, -106173803908, -76974346407, -74467511871, -67317728124, 3272711303, -1277283591, -3602083650, 0, 10238912857, 26150405312, 0, -37597946159, -99615201951, 0, -40868144698, -103993973001, 0, 135270286856, 306175493747, 0, 48504215870, 122490412750, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],281⟩

def v561 (x : Fin dimension → ℝ) : ℝ := v559 x+v560 x

theorem h561 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m561.Mem u ((D : ℝ)*v561 x) := by simpa only [v561,mul_add,mul_neg] using (round_mem (b := m561) hu (add_mem (h559 hu hx) (h560 hu hx)) (by decide +kernel))

def m562 : Model dimension := ⟨274760851382845458095103,![224910974708, -25250475854, -31575740712, -142959956662, 209980387719, 62919267181, 2606305952, -39209860781, 123095570969, 0, 0, 3684135299, 0, 0, -28167237988, 0, 0, 103508065862, 0, 0, 119781722074, 0, 0, -309483106392, 0, 0, -120511148037, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],137⟩

def v562 (x : Fin dimension → ℝ) : ℝ := v548 x*v44 x

theorem h562 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m562.Mem u ((D : ℝ)*v562 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h548 hu hx) (h44 hu hx) (by decide +kernel)

def m563 : Model dimension := ⟨189177847504106687461625,![142222367113, -10701513753, -5463728992, -18629125151, 103806583811, -14055079226, -71861205919, -106527588905, 126368282272, -1277283591, -3602083650, 3684135299, 10238912857, 26150405312, -28167237988, -37597946159, -99615201951, 103508065862, -40868144698, -103993973001, 119781722074, 135270286856, 306175493747, -309483106392, 48504215870, 122490412750, -120511148037, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],418⟩

def v563 (x : Fin dimension → ℝ) : ℝ := v561 x+v562 x

theorem h563 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m563.Mem u ((D : ℝ)*v563 x) := by simpa only [v563,mul_add,mul_neg] using (round_mem (b := m563) hu (add_mem (h561 hu hx) (h562 hu hx)) (by decide +kernel))

def m564 : Model dimension := ⟨127181989413832551228644,![44040240661, 23337137952, 8439500578, 292061706734, -30011524355, -99469761913, -283700307712, -186038218956, 197326427926, -5330046085, 473649517, 996986028, 42726515705, -3438600554, -7622505809, -156894512091, 13098721970, 28010940714, -170540901234, 13674500601, 32414852771, 564476728781, -40259996348, -83751086186, 202405877468, -16106656707, -32612247122, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],628⟩

def v564 (x : Fin dimension → ℝ) : ℝ := -(v553 x)

theorem h564 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m564.Mem u ((D : ℝ)*v564 x) := by simpa only [v564,mul_add,mul_neg] using (round_mem (b := m564) hu (neg_mem (h553 hu hx)) (by decide +kernel))

def m565 : Model dimension := ⟨-402925264616662272543018,![-299671628207, 325810790, 33092837748, 20027482231, -205959272676, -29376883552, 168803966776, 165233190495, -264680877129, 2974843556, -4076433823, -3655794813, -23846829443, 29594092489, 27950559406, 87567090567, -112733300486, -102711822334, 95183511167, -117688701900, -118860292229, -315049801124, 346495045557, 307102384477, -112968220285, 138620895575, 119584107029, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],616⟩

def v565 (x : Fin dimension → ℝ) : ℝ := -(v558 x)

theorem h565 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m565.Mem u ((D : ℝ)*v565 x) := by simpa only [v565,mul_add,mul_neg] using (round_mem (b := m565) hu (neg_mem (h558 hu hx)) (by decide +kernel))

def m566 : Model dimension := ⟨-189177847504106687461625,![-142222367113, 10701513753, 5463728992, 18629125151, -103806583811, 14055079226, 71861205919, 106527588905, -126368282272, 1277283591, 3602083650, -3684135299, -10238912857, -26150405312, 28167237988, 37597946159, 99615201951, -103508065862, 40868144698, 103993973001, -119781722074, -135270286856, -306175493747, 309483106392, -48504215870, -122490412750, 120511148037, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],418⟩

def v566 (x : Fin dimension → ℝ) : ℝ := -(v563 x)

theorem h566 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m566.Mem u ((D : ℝ)*v566 x) := by simpa only [v566,mul_add,mul_neg] using (round_mem (b := m566) hu (neg_mem (h563 hu hx)) (by decide +kernel))

def m567 : Model dimension := ⟨32207943379908264030987,![0, 0, 0, 36411522890, 0, -3371269200, -40771398521, -7811600496, 8962776363, -110335107366, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v567 (x : Fin dimension → ℝ) : ℝ := v165 x*v45 x

theorem h567 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m567.Mem u ((D : ℝ)*v567 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h165 hu hx) (h45 hu hx) (by decide +kernel)

def m568 : Model dimension := ⟨-793214644563411369129903,![-119787672761, 0, 14731820593, 0, 0, 0, 93801536724, 192383470054, -135474163371, 0, 0, 0, 583571518803, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v568 (x : Fin dimension → ℝ) : ℝ := v166 x*v48 x

theorem h568 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m568.Mem u ((D : ℝ)*v568 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h166 hu hx) (h48 hu hx) (by decide +kernel)

def m569 : Model dimension := ⟨-761006701183503105098916,![-119787672761, 0, 14731820593, 36411522890, 0, -3371269200, 53030138203, 184571869558, -126511387008, -110335107366, 0, 0, 583571518803, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14⟩

def v569 (x : Fin dimension → ℝ) : ℝ := v567 x+v568 x

theorem h569 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m569.Mem u ((D : ℝ)*v569 x) := by simpa only [v569,mul_add,mul_neg] using (round_mem (b := m569) hu (add_mem (h567 hu hx) (h568 hu hx)) (by decide +kernel))

def m570 : Model dimension := ⟨77178299628917329800067,![8685444774, -12396371979, 9176068461, 22231197363, 78445056127, -59793983821, -31694404451, 90032655603, 74583529588, 0, 0, 0, 0, 0, 0, -59715392437, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v570 (x : Fin dimension → ℝ) : ℝ := v164 x*v51 x

theorem h570 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m570.Mem u ((D : ℝ)*v570 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h164 hu hx) (h51 hu hx) (by decide +kernel)

def m571 : Model dimension := ⟨-683828401554585775298849,![-111102227987, -12396371979, 23907889054, 58642720253, 78445056127, -63165253021, 21335733752, 274604525161, -51927857420, -110335107366, 0, 0, 583571518803, 0, 0, -59715392437, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],25⟩

def v571 (x : Fin dimension → ℝ) : ℝ := v569 x+v570 x

theorem h571 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m571.Mem u ((D : ℝ)*v571 x) := by simpa only [v571,mul_add,mul_neg] using (round_mem (b := m571) hu (add_mem (h569 hu hx) (h570 hu hx)) (by decide +kernel))

def m572 : Model dimension := ⟨-90541071401940659320073,![-14710290965, -1641319369, 3165481113, -94593442215, -4823136465, 1113831315, 117439071091, 36358518984, -32071043157, -14608721737, 0, 0, 77266738895, 0, 0, -7906509291, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],13⟩

def v572 (x : Fin dimension → ℝ) : ℝ := v112 x*v571 x

theorem h572 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m572.Mem u ((D : ℝ)*v572 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h571 hu hx) (by decide +kernel)

def m573 : Model dimension := ⟨92165296740747135511873,![0, 0, 0, 104194135353, 0, -9647124083, -116670226314, -22353444590, 25647615354, 0, 0, 0, -67806416042, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v573 (x : Fin dimension → ℝ) : ℝ := v165 x*v48 x

theorem h573 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m573.Mem u ((D : ℝ)*v573 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h165 hu hx) (h48 hu hx) (by decide +kernel)

def m574 : Model dimension := ⟨-3262807168443337421099079,![-492734318581, 0, 60597834603, 0, 0, 0, 385843010503, 791349692654, -557259090481, 0, 0, 0, 0, 0, 0, 0, 0, 0, 795555614242, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],26⟩

def v574 (x : Fin dimension → ℝ) : ℝ := v166 x*v54 x

theorem h574 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m574.Mem u ((D : ℝ)*v574 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h166 hu hx) (h54 hu hx) (by decide +kernel)

def m575 : Model dimension := ⟨-3170641871702590285587206,![-492734318581, 0, 60597834603, 104194135353, 0, -9647124083, 269172784189, 768996248064, -531611475127, 0, 0, 0, -67806416042, 0, 0, 0, 0, 0, 795555614242, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],35⟩

def v575 (x : Fin dimension → ℝ) : ℝ := v573 x+v574 x

theorem h575 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m575.Mem u ((D : ℝ)*v575 x) := by simpa only [v575,mul_add,mul_neg] using (round_mem (b := m575) hu (add_mem (h573 hu hx) (h574 hu hx)) (by decide +kernel))

def m576 : Model dimension := ⟨14429222260587816541152,![1623827082, -2317620463, 1715553879, 4156335258, 14666054520, -11179057929, -5925572453, 16832467218, 13944105151, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -49266430536, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v576 (x : Fin dimension → ℝ) : ℝ := v164 x*v57 x

theorem h576 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m576.Mem u ((D : ℝ)*v576 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h164 hu hx) (h57 hu hx) (by decide +kernel)

def m577 : Model dimension := ⟨-3156212649442002469046054,![-491110491499, -2317620463, 62313388482, 108350470611, 14666054520, -20826182012, 263247211736, 785828715282, -517667369976, 0, 0, 0, -67806416042, 0, 0, 0, 0, 0, 795555614242, 0, 0, -49266430536, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],39⟩

def v577 (x : Fin dimension → ℝ) : ℝ := v575 x+v576 x

theorem h577 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m577.Mem u ((D : ℝ)*v577 x) := by simpa only [v577,mul_add,mul_neg] using (round_mem (b := m577) hu (add_mem (h575 hu hx) (h576 hu hx)) (by decide +kernel))

def m578 : Model dimension := ⟨440353470953684444793301,![101966303832, 48060533508, 26642177595, 232323433144, 300037809234, -242338493608, -339987831094, 237068195418, 399273291132, 0, 0, 0, 9460322853, 0, 0, 0, 0, 0, -110995587110, 0, 0, 6873631817, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],39⟩

def v578 (x : Fin dimension → ℝ) : ℝ := v113 x*v577 x

theorem h578 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m578.Mem u ((D : ℝ)*v578 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h577 hu hx) (by decide +kernel)

def m579 : Model dimension := ⟨349812399551743785473228,![87256012867, 46419214139, 29807658708, 137729990929, 295214672769, -241224662293, -222548760003, 273426714402, 367202247975, -14608721737, 0, 0, 86727061748, 0, 0, -7906509291, 0, 0, -110995587110, 0, 0, 6873631817, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],52⟩

def v579 (x : Fin dimension → ℝ) : ℝ := v572 x+v578 x

theorem h579 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m579.Mem u ((D : ℝ)*v579 x) := by simpa only [v579,mul_add,mul_neg] using (round_mem (b := m579) hu (add_mem (h572 hu hx) (h578 hu hx)) (by decide +kernel))

def m580 : Model dimension := ⟨97623939697334779242123,![0, 0, 0, 110365206278, 0, -10218491048, -123580214472, -23677364516, 27166638021, 0, 0, 0, 0, 0, 0, -75534857574, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v580 (x : Fin dimension → ℝ) : ℝ := v165 x*v51 x

theorem h580 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m580.Mem u ((D : ℝ)*v580 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h165 hu hx) (h51 hu hx) (by decide +kernel)

def m581 : Model dimension := ⟨-157082333790670606032397,![-23721860565, 0, 2917380277, 0, 0, 0, 18575759289, 38098192798, -26828296599, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 536334235234, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v581 (x : Fin dimension → ℝ) : ℝ := v166 x*v57 x

theorem h581 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m581.Mem u ((D : ℝ)*v581 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h166 hu hx) (h57 hu hx) (by decide +kernel)

def m582 : Model dimension := ⟨-59458394093335826790274,![-23721860565, 0, 2917380277, 110365206278, 0, -10218491048, -105004455183, 14420828282, 338341422, 0, 0, 0, 0, 0, 0, -75534857574, 0, 0, 0, 0, 0, 536334235234, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],13⟩

def v582 (x : Fin dimension → ℝ) : ℝ := v580 x+v581 x

theorem h582 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m582.Mem u ((D : ℝ)*v582 x) := by simpa only [v582,mul_add,mul_neg] using (round_mem (b := m582) hu (add_mem (h580 hu hx) (h581 hu hx)) (by decide +kernel))

def m583 : Model dimension := ⟨302588168510519219506658,![34052484177, -48601686115, 35976042010, 87160475498, 307554662080, -234430560653, -124262284101, 352985444044, 292415014682, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -95686398106, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],30⟩

def v583 (x : Fin dimension → ℝ) : ℝ := v164 x*v60 x

theorem h583 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m583.Mem u ((D : ℝ)*v583 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h164 hu hx) (h60 hu hx) (by decide +kernel)

def m584 : Model dimension := ⟨243129774417183392716384,![10330623612, -48601686115, 38893422287, 197525681776, 307554662080, -244649051701, -229266739284, 367406272326, 292753356104, 0, 0, 0, 0, 0, 0, -75534857574, 0, 0, 0, 0, 0, 536334235234, 0, 0, -95686398106, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],43⟩

def v584 (x : Fin dimension → ℝ) : ℝ := v582 x+v583 x

theorem h584 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m584.Mem u ((D : ℝ)*v584 x) := by simpa only [v584,mul_add,mul_neg] using (round_mem (b := m584) hu (add_mem (h582 hu hx) (h583 hu hx)) (by decide +kernel))

def m585 : Model dimension := ⟨-244812358419660873345851,![-51182118861, 48938034963, -27391348185, -170374055178, -350807826273, 205625407609, 230853383901, -369948914081, -294779361001, 0, 0, 0, 0, 0, 0, 76057597922, 0, 0, 0, 0, 0, -540045946012, 0, 0, 96348597555, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],51⟩

def v585 (x : Fin dimension → ℝ) : ℝ := v111 x*v584 x

theorem h585 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m585.Mem u ((D : ℝ)*v585 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h584 hu hx) (by decide +kernel)

def m586 : Model dimension := ⟨105000041132082912127377,![36073894006, 95357249102, 2416310523, -32644064249, -55593153504, -35599254684, 8304623898, -96522199679, 72422886974, -14608721737, 0, 0, 86727061748, 0, 0, 68151088631, 0, 0, -110995587110, 0, 0, -533172314195, 0, 0, 96348597555, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],103⟩

def v586 (x : Fin dimension → ℝ) : ℝ := v579 x+v585 x

theorem h586 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m586.Mem u ((D : ℝ)*v586 x) := by simpa only [v586,mul_add,mul_neg] using (round_mem (b := m586) hu (add_mem (h579 hu hx) (h585 hu hx)) (by decide +kernel))

def m587 : Model dimension := ⟨-263564869686863258270489,![0, 0, 0, -297963709525, 0, 27587856728, 333641555793, 63924089855, -73344421790, 0, -118480205425, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],21⟩

def v587 (x : Fin dimension → ℝ) : ℝ := v165 x*v46 x

theorem h587 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m587.Mem u ((D : ℝ)*v587 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h165 hu hx) (h46 hu hx) (by decide +kernel)

def m588 : Model dimension := ⟨-81104390591220510721395,![-12248016683, 0, 1506295099, 0, 0, 0, 9590993465, 19670771594, -13851924616, 0, 0, 0, 0, 567524063885, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v588 (x : Fin dimension → ℝ) : ℝ := v166 x*v49 x

theorem h588 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m588.Mem u ((D : ℝ)*v588 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h166 hu hx) (h49 hu hx) (by decide +kernel)

def m589 : Model dimension := ⟨-344669260278083768991884,![-12248016683, 0, 1506295099, -297963709525, 0, 27587856728, 343232549258, 83594861449, -87196346406, 0, -118480205425, 0, 0, 567524063885, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],24⟩

def v589 (x : Fin dimension → ℝ) : ℝ := v587 x+v588 x

theorem h589 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m589.Mem u ((D : ℝ)*v589 x) := by simpa only [v589,mul_add,mul_neg] using (round_mem (b := m589) hu (add_mem (h587 hu hx) (h588 hu hx)) (by decide +kernel))

def m590 : Model dimension := ⟨13688866432528855663110,![1540509366, -2198704572, 1627529709, 3943075875, 13913546953, -10605466328, -5621534438, 15968802151, 13228640428, 0, 0, 0, 0, 0, 0, 0, -60243945103, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v590 (x : Fin dimension → ℝ) : ℝ := v164 x*v52 x

theorem h590 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m590.Mem u ((D : ℝ)*v590 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h164 hu hx) (h52 hu hx) (by decide +kernel)

def m591 : Model dimension := ⟨-330980393845554913328774,![-10707507317, -2198704572, 3133824808, -294020633650, 13913546953, 16982390400, 337611014820, 99563663600, -73967705978, 0, -118480205425, 0, 0, 567524063885, 0, 0, -60243945103, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],28⟩

def v591 (x : Fin dimension → ℝ) : ℝ := v589 x+v590 x

theorem h591 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m591.Mem u ((D : ℝ)*v591 x) := by simpa only [v591,mul_add,mul_neg] using (round_mem (b := m591) hu (add_mem (h589 hu hx) (h590 hu hx)) (by decide +kernel))

def m592 : Model dimension := ⟨-43822864630492717440498,![-1417708276, -291115530, 414928446, -88471625043, -5519371856, 6835548905, 100175277707, 13182548070, -21988519844, 0, -15687158817, 0, 0, 75142004447, 0, 0, -7976491358, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v592 (x : Fin dimension → ℝ) : ℝ := v112 x*v591 x

theorem h592 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m592.Mem u ((D : ℝ)*v592 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h591 hu hx) (by decide +kernel)

def m593 : Model dimension := ⟨9423691654018282802584,![0, 0, 0, 10653613002, 0, -986396463, -11929264885, -2285588792, 2622410249, 0, 0, 0, 0, -65941828122, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v593 (x : Fin dimension → ℝ) : ℝ := v165 x*v49 x

theorem h593 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m593.Mem u ((D : ℝ)*v593 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h165 hu hx) (h49 hu hx) (by decide +kernel)

def m594 : Model dimension := ⟨-1015621105363933127299832,![-153374486279, 0, 18862420175, 0, 0, 0, 120102195623, 246325145217, -173459252794, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 770831419012, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v594 (x : Fin dimension → ℝ) : ℝ := v166 x*v55 x

theorem h594 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m594.Mem u ((D : ℝ)*v594 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h166 hu hx) (h55 hu hx) (by decide +kernel)

def m595 : Model dimension := ⟨-1006197413709914844497248,![-153374486279, 0, 18862420175, 10653613002, 0, -986396463, 108172930738, 244039556425, -170836842545, 0, 0, 0, 0, -65941828122, 0, 0, 0, 0, 0, 770831419012, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],13⟩

def v595 (x : Fin dimension → ℝ) : ℝ := v593 x+v594 x

theorem h595 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m595.Mem u ((D : ℝ)*v595 x) := by simpa only [v595,mul_add,mul_neg] using (round_mem (b := m595) hu (add_mem (h593 hu hx) (h594 hu hx)) (by decide +kernel))

def m596 : Model dimension := ⟨10977285410386955880559,![1235355102, -1763170657, 1305137881, 3162005378, 11157459730, -8504665552, -4507983789, 12805596412, 10608224010, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -42460463332, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v596 (x : Fin dimension → ℝ) : ℝ := v164 x*v58 x

theorem h596 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m596.Mem u ((D : ℝ)*v596 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h164 hu hx) (h58 hu hx) (by decide +kernel)

def m597 : Model dimension := ⟨-995220128299527888616689,![-152139131177, -1763170657, 20167558056, 13815618380, 11157459730, -9491062015, 103664946949, 256845152837, -160228618535, 0, 0, 0, 0, -65941828122, 0, 0, 0, 0, 0, 770831419012, 0, 0, -42460463332, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],17⟩

def v597 (x : Fin dimension → ℝ) : ℝ := v595 x+v596 x

theorem h597 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m597.Mem u ((D : ℝ)*v597 x) := by simpa only [v597,mul_add,mul_neg] using (round_mem (b := m597) hu (add_mem (h595 hu hx) (h596 hu hx)) (by decide +kernel))

def m598 : Model dimension := ⟨138852696739919511622817,![31772857998, 15298532182, 8328450002, 76095619385, 93696748270, -76006442778, -110087438782, 73488971551, 125480307570, 0, 0, 0, 0, 9200176325, 0, 0, 0, 0, 0, -107546077715, 0, 0, 5924066114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],16⟩

def v598 (x : Fin dimension → ℝ) : ℝ := v113 x*v597 x

theorem h598 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m598.Mem u ((D : ℝ)*v598 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h597 hu hx) (by decide +kernel)

def m599 : Model dimension := ⟨95029832109426794182319,![30355149722, 15007416652, 8743378448, -12376005658, 88177376414, -69170893873, -9912161075, 86671519621, 103491787726, 0, -15687158817, 0, 0, 84342180772, 0, 0, -7976491358, 0, 0, -107546077715, 0, 0, 5924066114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],27⟩

def v599 (x : Fin dimension → ℝ) : ℝ := v592 x+v598 x

theorem h599 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m599.Mem u ((D : ℝ)*v599 x) := by simpa only [v599,mul_add,mul_neg] using (round_mem (b := m599) hu (add_mem (h592 hu hx) (h598 hu hx)) (by decide +kernel))

def m600 : Model dimension := ⟨17315243760998287896878,![0, 0, 0, 19575121178, 0, -1812420846, -21919024619, -4199577885, 4818459089, 0, 0, 0, 0, 0, 0, 0, -76203431433, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v600 (x : Fin dimension → ℝ) : ℝ := v165 x*v52 x

theorem h600 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m600.Mem u ((D : ℝ)*v600 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h165 hu hx) (h52 hu hx) (by decide +kernel)

def m601 : Model dimension := ⟨-119503156844408912597513,![-18046823951, 0, 2219448518, 0, 0, 0, 14131836612, 28983872340, -20410099971, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 462241730956, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v601 (x : Fin dimension → ℝ) : ℝ := v166 x*v58 x

theorem h601 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m601.Mem u ((D : ℝ)*v601 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h166 hu hx) (h58 hu hx) (by decide +kernel)

def m602 : Model dimension := ⟨-102187913083410624700635,![-18046823951, 0, 2219448518, 19575121178, 0, -1812420846, -7787188007, 24784294455, -15591640882, 0, 0, 0, 0, 0, 0, 0, -76203431433, 0, 0, 0, 0, 0, 462241730956, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],6⟩

def v602 (x : Fin dimension → ℝ) : ℝ := v600 x+v601 x

theorem h602 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m602.Mem u ((D : ℝ)*v602 x) := by simpa only [v602,mul_add,mul_neg] using (round_mem (b := m602) hu (add_mem (h600 hu hx) (h601 hu hx)) (by decide +kernel))

def m603 : Model dimension := ⟨123183544631715925376514,![13862755193, -19785730553, 14645834959, 35483001125, 125205402543, -95436604720, -50587135297, 143700259051, 119042057029, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -92010720627, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14⟩

def v603 (x : Fin dimension → ℝ) : ℝ := v164 x*v61 x

theorem h603 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m603.Mem u ((D : ℝ)*v603 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h164 hu hx) (h61 hu hx) (by decide +kernel)

def m604 : Model dimension := ⟨20995631548305300675879,![-4184068758, -19785730553, 16865283477, 55058122303, 125205402543, -97249025566, -58374323304, 168484553506, 103450416147, 0, 0, 0, 0, 0, 0, 0, -76203431433, 0, 0, 0, 0, 0, 462241730956, 0, 0, -92010720627, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],20⟩

def v604 (x : Fin dimension → ℝ) : ℝ := v602 x+v603 x

theorem h604 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m604.Mem u ((D : ℝ)*v604 x) := by simpa only [v604,mul_add,mul_neg] using (round_mem (b := m604) hu (add_mem (h602 hu hx) (h603 hu hx)) (by decide +kernel))

def m605 : Model dimension := ⟨-21140932196281360486679,![691440794, 19922658059, -15965487088, -52976410004, -129623241604, 94405918152, 58778303865, -169650553907, -104166346624, 0, 0, 0, 0, 0, 0, 0, 76730798659, 0, 0, 0, 0, 0, -465440683218, 0, 0, 92647482484, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],26⟩

def v605 (x : Fin dimension → ℝ) : ℝ := v111 x*v604 x

theorem h605 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m605.Mem u ((D : ℝ)*v605 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h604 hu hx) (by decide +kernel)

def m606 : Model dimension := ⟨73888899913145433695640,![31046590516, 34930074711, -7222108640, -65352415662, -41445865190, 25235024279, 48866142790, -82979034286, -674558898, 0, -15687158817, 0, 0, 84342180772, 0, 0, 68754307301, 0, 0, -107546077715, 0, 0, -459516617104, 0, 0, 92647482484, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],53⟩

def v606 (x : Fin dimension → ℝ) : ℝ := v599 x+v605 x

theorem h606 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m606.Mem u ((D : ℝ)*v606 x) := by simpa only [v606,mul_add,mul_neg] using (round_mem (b := m606) hu (add_mem (h599 hu hx) (h605 hu hx)) (by decide +kernel))

def m607 : Model dimension := ⟨130021116915254843481337,![0, 0, 0, 146990660624, 0, -13609567729, -164591160366, -31534861117, 36182074083, 0, 0, -109013759124, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v607 (x : Fin dimension → ℝ) : ℝ := v165 x*v47 x

theorem h607 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m607.Mem u ((D : ℝ)*v607 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h165 hu hx) (h47 hu hx) (by decide +kernel)

def m608 : Model dimension := ⟨-223099035299144258656617,![-33691402973, 0, 4143462284, 0, 0, 0, 26382559243, 54109649728, -38103375124, 0, 0, 0, 0, 0, 549925501896, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v608 (x : Fin dimension → ℝ) : ℝ := v166 x*v50 x

theorem h608 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m608.Mem u ((D : ℝ)*v608 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h166 hu hx) (h50 hu hx) (by decide +kernel)

def m609 : Model dimension := ⟨-93077918383889415175280,![-33691402973, 0, 4143462284, 146990660624, 0, -13609567729, -138208601123, 22574788611, -1921301041, 0, 0, -109013759124, 0, 0, 549925501896, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],16⟩

def v609 (x : Fin dimension → ℝ) : ℝ := v607 x+v608 x

theorem h609 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m609.Mem u ((D : ℝ)*v609 x) := by simpa only [v609,mul_add,mul_neg] using (round_mem (b := m609) hu (add_mem (h607 hu hx) (h608 hu hx)) (by decide +kernel))

def m610 : Model dimension := ⟨35733310142372844596862,![4021333630, -5739481262, 4248490855, 10292974502, 36319814420, -27684426565, -14674409640, 41684836555, 34531939769, 0, 0, 0, 0, 0, 0, 0, 0, -56313914613, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],7⟩

def v610 (x : Fin dimension → ℝ) : ℝ := v164 x*v53 x

theorem h610 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m610.Mem u ((D : ℝ)*v610 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h164 hu hx) (h53 hu hx) (by decide +kernel)

def m611 : Model dimension := ⟨-57344608241516570578418,![-29670069343, -5739481262, 8391953139, 157283635126, 36319814420, -41293994294, -152883010763, 64259625166, 32610638728, 0, 0, -109013759124, 0, 0, 549925501896, 0, 0, -56313914613, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],23⟩

def v611 (x : Fin dimension → ℝ) : ℝ := v609 x+v610 x

theorem h611 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m611.Mem u ((D : ℝ)*v611 x) := by simpa only [v611,mul_add,mul_neg] using (round_mem (b := m611) hu (add_mem (h609 hu hx) (h610 hu hx)) (by decide +kernel))

def m612 : Model dimension := ⟨-7592609867487374481776,![-3928412246, -759925709, 1111121484, 12241307376, 3533417634, -4672723646, -10630865808, 8508180265, 2204893396, 0, 0, -14433770996, 0, 0, 72811898452, 0, 0, -7456142729, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],8⟩

def v612 (x : Fin dimension → ℝ) : ℝ := v112 x*v611 x

theorem h612 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m612.Mem u ((D : ℝ)*v612 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h611 hu hx) (by decide +kernel)

def m613 : Model dimension := ⟨25922351449067678783431,![0, 0, 0, 29305574778, 0, -2713343848, -32814592011, -6287115294, 7213631622, 0, 0, 0, 0, 0, -63897013772, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v613 (x : Fin dimension → ℝ) : ℝ := v165 x*v50 x

theorem h613 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m613.Mem u ((D : ℝ)*v613 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h165 hu hx) (h50 hu hx) (by decide +kernel)

def m614 : Model dimension := ⟨-319749709925708332081380,![-48287148858, 0, 5938487638, 0, 0, 0, 37811977330, 77550961982, -54610469861, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 798721786019, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v614 (x : Fin dimension → ℝ) : ℝ := v166 x*v56 x

theorem h614 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m614.Mem u ((D : ℝ)*v614 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h166 hu hx) (h56 hu hx) (by decide +kernel)

def m615 : Model dimension := ⟨-293827358476640653297949,![-48287148858, 0, 5938487638, 29305574778, 0, -2713343848, 4997385319, 71263846688, -47396838239, 0, 0, 0, 0, 0, -63897013772, 0, 0, 0, 0, 0, 798721786019, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v615 (x : Fin dimension → ℝ) : ℝ := v613 x+v614 x

theorem h615 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m615.Mem u ((D : ℝ)*v615 x) := by simpa only [v615,mul_add,mul_neg] using (round_mem (b := m615) hu (add_mem (h613 hu hx) (h614 hu hx)) (by decide +kernel))

def m616 : Model dimension := ⟨32081090754545305670261,![3610322375, -5152862092, 3814262383, 9240953268, 32607649779, -24854865043, -13174572004, 37424325350, 31002509682, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -38610461225, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],6⟩

def v616 (x : Fin dimension → ℝ) : ℝ := v164 x*v59 x

theorem h616 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m616.Mem u ((D : ℝ)*v616 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h164 hu hx) (h59 hu hx) (by decide +kernel)

def m617 : Model dimension := ⟨-261746267722095347627688,![-44676826483, -5152862092, 9752750021, 38546528046, 32607649779, -27568208891, -8177186685, 108688172038, -16394328557, 0, 0, 0, 0, 0, -63897013772, 0, 0, 0, 0, 0, 798721786019, 0, 0, -38610461225, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],16⟩

def v617 (x : Fin dimension → ℝ) : ℝ := v615 x+v616 x

theorem h617 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m617.Mem u ((D : ℝ)*v617 x) := by simpa only [v617,mul_add,mul_neg] using (round_mem (b := m617) hu (add_mem (h615 hu hx) (h616 hu hx)) (by decide +kernel))

def m618 : Model dimension := ⟨36518729978784663691691,![9007049525, 4677792995, 1569741835, 15142362381, 20502569964, -16491913332, -24008597612, 13588427956, 29409627502, 0, 0, 0, 0, 0, 8914884681, 0, 0, 0, 0, 0, -111437330074, 0, 0, 5386915428, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v618 (x : Fin dimension → ℝ) : ℝ := v113 x*v617 x

theorem h618 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m618.Mem u ((D : ℝ)*v618 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h617 hu hx) (by decide +kernel)

def m619 : Model dimension := ⟨28926120111297289209915,![5078637279, 3917867286, 2680863319, 27383669757, 24035987598, -21164636978, -34639463420, 22096608221, 31614520898, 0, 0, -14433770996, 0, 0, 81726783133, 0, 0, -7456142729, 0, 0, -111437330074, 0, 0, 5386915428, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],17⟩

def v619 (x : Fin dimension → ℝ) : ℝ := v612 x+v618 x

theorem h619 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m619.Mem u ((D : ℝ)*v619 x) := by simpa only [v619,mul_add,mul_neg] using (round_mem (b := m619) hu (add_mem (h612 hu hx) (h618 hu hx)) (by decide +kernel))

def m620 : Model dimension := ⟨45199577229583285018772,![0, 0, 0, 51098743608, 0, -4731129237, -57217250865, -10962545349, 12578068014, 0, 0, 0, 0, 0, 0, 0, 0, -71232279420, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v620 (x : Fin dimension → ℝ) : ℝ := v165 x*v53 x

theorem h620 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m620.Mem u ((D : ℝ)*v620 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h165 hu hx) (h53 hu hx) (by decide +kernel)

def m621 : Model dimension := ⟨-349247694384672183034269,![-52741800488, 0, 6486333065, 0, 0, 0, 41300259211, 84705298641, -59648469087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 420329055059, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v621 (x : Fin dimension → ℝ) : ℝ := v166 x*v59 x

theorem h621 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m621.Mem u ((D : ℝ)*v621 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h166 hu hx) (h59 hu hx) (by decide +kernel)

def m622 : Model dimension := ⟨-304048117155088898015497,![-52741800488, 0, 6486333065, 51098743608, 0, -4731129237, -15916991654, 73742753292, -47070401073, 0, 0, 0, 0, 0, 0, 0, 0, -71232279420, 0, 0, 0, 0, 0, 420329055059, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v622 (x : Fin dimension → ℝ) : ℝ := v620 x+v621 x

theorem h622 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m622.Mem u ((D : ℝ)*v622 x) := by simpa only [v622,mul_add,mul_neg] using (round_mem (b := m622) hu (add_mem (h620 hu hx) (h621 hu hx)) (by decide +kernel))

def m623 : Model dimension := ⟨83937453302497821851532,![9446102320, -13482026673, 9979694054, 24178170541, 85315150336, -65030646553, -34470150371, 97917573485, 81115437397, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -81436162053, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v623 (x : Fin dimension → ℝ) : ℝ := v164 x*v62 x

theorem h623 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m623.Mem u ((D : ℝ)*v623 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h164 hu hx) (h62 hu hx) (by decide +kernel)

def m624 : Model dimension := ⟨-220110663852591076163965,![-43295698168, -13482026673, 16466027119, 75276914149, 85315150336, -69761775790, -50387142025, 171660326777, 34045036324, 0, 0, 0, 0, 0, 0, 0, 0, -71232279420, 0, 0, 0, 0, 0, 420329055059, 0, 0, -81436162053, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],21⟩

def v624 (x : Fin dimension → ℝ) : ℝ := v622 x+v623 x

theorem h624 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m624.Mem u ((D : ℝ)*v624 x) := by simpa only [v624,mul_add,mul_neg] using (round_mem (b := m624) hu (add_mem (h622 hu hx) (h623 hu hx)) (by decide +kernel))

def m625 : Model dimension := ⟨221633943683952170429723,![80514348080, 13575329283, -27236736763, -101616383221, -48674467455, 107106314290, 50735847153, -172848305174, -34280645614, 0, 0, 0, 0, 0, 0, 0, 0, 71725243698, 0, 0, 0, 0, 0, -423237949889, 0, 0, 81999742486, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],27⟩

def v625 (x : Fin dimension → ℝ) : ℝ := v111 x*v624 x

theorem h625 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m625.Mem u ((D : ℝ)*v625 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h624 hu hx) (by decide +kernel)

def m626 : Model dimension := ⟨250560063795249459639638,![85592985359, 17493196569, -24555873444, -74232713464, -24638479857, 85941677312, 16096383733, -150751696953, -2666124716, 0, 0, -14433770996, 0, 0, 81726783133, 0, 0, 64269100969, 0, 0, -111437330074, 0, 0, -417851034461, 0, 0, 81999742486, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],44⟩

def v626 (x : Fin dimension → ℝ) : ℝ := v619 x+v625 x

theorem h626 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m626.Mem u ((D : ℝ)*v626 x) := by simpa only [v626,mul_add,mul_neg] using (round_mem (b := m626) hu (add_mem (h619 hu hx) (h625 hu hx)) (by decide +kernel))

def m627 : Model dimension := ⟨-105000041132082912127377,![-36073894006, -95357249102, -2416310523, 32644064249, 55593153504, 35599254684, -8304623898, 96522199679, -72422886974, 14608721737, 0, 0, -86727061748, 0, 0, -68151088631, 0, 0, 110995587110, 0, 0, 533172314195, 0, 0, -96348597555, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],103⟩

def v627 (x : Fin dimension → ℝ) : ℝ := -(v586 x)

theorem h627 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m627.Mem u ((D : ℝ)*v627 x) := by simpa only [v627,mul_add,mul_neg] using (round_mem (b := m627) hu (neg_mem (h586 hu hx)) (by decide +kernel))

def m628 : Model dimension := ⟨-250560063795249459639638,![-85592985359, -17493196569, 24555873444, 74232713464, 24638479857, -85941677312, -16096383733, 150751696953, 2666124716, 0, 0, 14433770996, 0, 0, -81726783133, 0, 0, -64269100969, 0, 0, 111437330074, 0, 0, 417851034461, 0, 0, -81999742486, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],44⟩

def v628 (x : Fin dimension → ℝ) : ℝ := -(v626 x)

theorem h628 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m628.Mem u ((D : ℝ)*v628 x) := by simpa only [v628,mul_add,mul_neg] using (round_mem (b := m628) hu (neg_mem (h626 hu hx)) (by decide +kernel))

def m629 : Model dimension := ⟨-112281494169242461854292,![-38575515551, -101970002046, -2583874758, 34907836893, 49398729601, 30671408313, -8880525852, 115938399036, -87000154915, 15621794876, 0, 0, -92741335841, 0, 0, -72877172030, 0, 0, 118692814141, 0, 0, 570146291773, 0, 0, -103030097683, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],115⟩

def v629 (x : Fin dimension → ℝ) : ℝ := v627 x*v12 x

theorem h629 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m629.Mem u ((D : ℝ)*v629 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h627 hu hx) (h12 hu hx) (by decide +kernel)

def m630 : Model dimension := ⟨-6538708437180118781766,![-2747430312, -3091094528, 639111731, -1608817170, 3667701491, -1548723260, 3952871746, 7343128836, -1759887338, 0, 1388216063, 0, 0, -7463758828, 0, 0, -6084328901, 0, 0, 9517159500, 0, 0, 40664364807, 0, 0, -8198726414, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v630 (x : Fin dimension → ℝ) : ℝ := v606 x*v24 x

theorem h630 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m630.Mem u ((D : ℝ)*v630 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h606 hu hx) (h24 hu hx) (by decide +kernel)

def m631 : Model dimension := ⟨-118820202606422580636058,![-41322945863, -105061096574, -1944763027, 33299019723, 53066431092, 29122685053, -4927654106, 123281527872, -88760042253, 15621794876, 1388216063, 0, -92741335841, -7463758828, 0, -72877172030, -6084328901, 0, 118692814141, 9517159500, 0, 570146291773, 40664364807, 0, -103030097683, -8198726414, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],125⟩

def v631 (x : Fin dimension → ℝ) : ℝ := v629 x+v630 x

theorem h631 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m631.Mem u ((D : ℝ)*v631 x) := by simpa only [v631,mul_add,mul_neg] using (round_mem (b := m631) hu (add_mem (h629 hu hx) (h630 hu hx)) (by decide +kernel))

def m632 : Model dimension := ⟨50724885943033547574852,![17327958630, 3541427901, -4971238676, 7121890227, -2201519832, 17398549926, 31544613488, -38798646093, -539746319, 0, 0, -2922059391, 0, 0, 16545261404, 0, 0, 13011023253, 0, 0, -22560043178, 0, 0, -84592275972, 0, 0, 16600520937, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14⟩

def v632 (x : Fin dimension → ℝ) : ℝ := v628 x*v36 x

theorem h632 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m632.Mem u ((D : ℝ)*v632 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h628 hu hx) (h36 hu hx) (by decide +kernel)

def m633 : Model dimension := ⟨-68095316663389033061206,![-23994987233, -101519668673, -6916001703, 40420909950, 50864911260, 46521234979, 26616959382, 84482881779, -89299788572, 15621794876, 1388216063, -2922059391, -92741335841, -7463758828, 16545261404, -72877172030, -6084328901, 13011023253, 118692814141, 9517159500, -22560043178, 570146291773, 40664364807, -84592275972, -103030097683, -8198726414, 16600520937, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],139⟩

def v633 (x : Fin dimension → ℝ) : ℝ := v631 x+v632 x

theorem h633 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m633.Mem u ((D : ℝ)*v633 x) := by simpa only [v633,mul_add,mul_neg] using (round_mem (b := m633) hu (add_mem (h631 hu hx) (h632 hu hx)) (by decide +kernel))

def m634 : Model dimension := ⟨62667352973671411466908,![21530043459, 70580175574, 12737174853, -19483012337, -33179756274, -21246763666, 4956462793, -67836382914, 46497287183, -8718948219, 0, 0, 51761459637, 0, 0, 40674730036, 0, 0, -66245684868, 0, 0, -318214138292, 0, 0, 57503897202, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],67⟩

def v634 (x : Fin dimension → ℝ) : ℝ := v627 x*v16 x

theorem h634 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m634.Mem u ((D : ℝ)*v634 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h627 hu hx) (h16 hu hx) (by decide +kernel)

def m635 : Model dimension := ⟨56274969780556927743434,![32143970994, 26603304436, -6545629268, -49773446631, -31565834839, 19219398724, 30562444904, -63198161731, 9097520600, 0, -11947591443, 0, 0, 64236355931, 0, 0, 52364381797, 0, 0, -81908815540, 0, 0, -349975216461, 0, 0, 70561806755, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],45⟩

def v635 (x : Fin dimension → ℝ) : ℝ := v606 x*v28 x

theorem h635 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m635.Mem u ((D : ℝ)*v635 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h606 hu hx) (h28 hu hx) (by decide +kernel)

def m636 : Model dimension := ⟨118942322754228339210342,![53674014453, 97183480010, 6191545585, -69256458968, -64745591113, -2027364942, 35518907697, -131034544645, 55594807783, -8718948219, -11947591443, 0, 51761459637, 64236355931, 0, 40674730036, 52364381797, 0, -66245684868, -81908815540, 0, -318214138292, -349975216461, 0, 57503897202, 70561806755, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],112⟩

def v636 (x : Fin dimension → ℝ) : ℝ := v634 x+v635 x

theorem h636 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m636.Mem u ((D : ℝ)*v636 x) := by simpa only [v636,mul_add,mul_neg] using (round_mem (b := m636) hu (add_mem (h634 hu hx) (h635 hu hx)) (by decide +kernel))

def m637 : Model dimension := ⟨-186000374858809859128874,![-89003909767, -16775551202, 18228769567, 55105799072, 18290091485, -63797813402, -21638219141, 155642569066, 1979166947, 0, 0, 10714743504, 0, 0, -60668935298, 0, 0, -47709426199, 0, 0, 82724217312, 0, 0, 310186898373, 0, 0, -60871563527, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],38⟩

def v637 (x : Fin dimension → ℝ) : ℝ := v628 x*v40 x

theorem h637 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m637.Mem u ((D : ℝ)*v637 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h628 hu hx) (h40 hu hx) (by decide +kernel)

def m638 : Model dimension := ⟨-67058052104581519918532,![-35329895314, 80407928808, 24420315152, -14150659896, -46455499628, -65825178344, 13880688556, 24608024421, 57573974730, -8718948219, -11947591443, 10714743504, 51761459637, 64236355931, -60668935298, 40674730036, 52364381797, -47709426199, -66245684868, -81908815540, 82724217312, -318214138292, -349975216461, 310186898373, 57503897202, 70561806755, -60871563527, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],150⟩

def v638 (x : Fin dimension → ℝ) : ℝ := v636 x+v637 x

theorem h638 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m638.Mem u ((D : ℝ)*v638 x) := by simpa only [v638,mul_add,mul_neg] using (round_mem (b := m638) hu (add_mem (h636 hu hx) (h637 hu hx)) (by decide +kernel))

def m639 : Model dimension := ⟨26906954973410575181923,![9244173919, 11113933677, 13174700751, -8365257360, -6370819472, -11938948702, 2128114798, -24734452032, 18558843767, -3743581562, 0, 0, 22224383155, 0, 0, 17464167189, 0, 0, -28443353283, 0, 0, -136628931726, 0, 0, 24689965339, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],31⟩

def v639 (x : Fin dimension → ℝ) : ℝ := v627 x*v20 x

theorem h639 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m639.Mem u ((D : ℝ)*v639 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h627 hu hx) (h20 hu hx) (by decide +kernel)

def m640 : Model dimension := ⟨-49726588818697026771529,![-29177370561, -23507637339, 7251404633, 49774343584, 27892707822, -25253387498, -32886490292, 55844170415, 453972288, 0, 10557321832, 0, 0, -56761556178, 0, 0, -46271052522, 0, 0, 72377577578, 0, 0, 309250698020, 0, 0, -62350952200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],41⟩

def v640 (x : Fin dimension → ℝ) : ℝ := v606 x*v32 x

theorem h640 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m640.Mem u ((D : ℝ)*v640 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h606 hu hx) (h32 hu hx) (by decide +kernel)

def m641 : Model dimension := ⟨-22819633845286451589606,![-19933196642, -12393703662, 20426105384, 41409086224, 21521888350, -37192336200, -30758375494, 31109718383, 19012816055, -3743581562, 10557321832, 0, 22224383155, -56761556178, 0, 17464167189, -46271052522, 0, -28443353283, 72377577578, 0, -136628931726, 309250698020, 0, 24689965339, -62350952200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],72⟩

def v641 (x : Fin dimension → ℝ) : ℝ := v639 x+v640 x

theorem h641 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m641.Mem u ((D : ℝ)*v641 x) := by simpa only [v641,mul_add,mul_neg] using (round_mem (b := m641) hu (add_mem (h639 hu hx) (h640 hu hx)) (by decide +kernel))

def m642 : Model dimension := ⟨-187442288666189626911599,![-92338216356, -4416946967, 18370082801, 63967105106, -15239117080, -64292387395, -12041595777, 112776324643, 1994509863, 0, 0, 10797806436, 0, 0, -61139253574, 0, 0, -48079279649, 0, 0, 83365512746, 0, 0, 312591532084, 0, 0, -61343452619, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],38⟩

def v642 (x : Fin dimension → ℝ) : ℝ := v628 x*v44 x

theorem h642 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m642.Mem u ((D : ℝ)*v642 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h628 hu hx) (h44 hu hx) (by decide +kernel)

def m643 : Model dimension := ⟨-210261922511476078501205,![-112271412998, -16810650629, 38796188185, 105376191330, 6282771270, -101484723595, -42799971271, 143886043026, 21007325918, -3743581562, 10557321832, 10797806436, 22224383155, -56761556178, -61139253574, 17464167189, -46271052522, -48079279649, -28443353283, 72377577578, 83365512746, -136628931726, 309250698020, 312591532084, 24689965339, -62350952200, -61343452619, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],110⟩

def v643 (x : Fin dimension → ℝ) : ℝ := v641 x+v642 x

theorem h643 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m643.Mem u ((D : ℝ)*v643 x) := by simpa only [v643,mul_add,mul_neg] using (round_mem (b := m643) hu (add_mem (h641 hu hx) (h642 hu hx)) (by decide +kernel))

def m644 : Model dimension := ⟨59086672750443518167438,![20045253428, -78182530721, 1523498875, 332482616684, 20853386905, -52948526934, -257083348330, -101555337177, 108026639354, 10291748791, 1861865580, -1925073363, -50014820136, -10902359382, 8922755595, -229771684121, 7014393069, 41021963967, -51848087093, 23191660101, 9854809593, 1134623020554, 404368459, -168343362158, 99375779785, -24305383121, -16011726185, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],767⟩

def v644 (x : Fin dimension → ℝ) : ℝ := v564 x+v633 x

theorem h644 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m644.Mem u ((D : ℝ)*v644 x) := by simpa only [v644,mul_add,mul_neg] using (round_mem (b := m644) hu (add_mem (h564 hu hx) (h633 hu hx)) (by decide +kernel))

def m645 : Model dimension := ⟨-469983316721243792461550,![-335001523521, 80733739598, 57513152900, 5876822335, -252414772304, -95202061896, 182684655332, 189841214916, -207106902399, -5744104663, -16024025266, 7058948691, 27914630194, 93830448420, -32718375892, 128241820603, -60368918689, -150421248533, 28937826299, -199597517440, -36136074917, -633263939416, -3480170904, 617289282850, -55464323083, 209182702330, 58712543502, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],766⟩

def v645 (x : Fin dimension → ℝ) : ℝ := v565 x+v638 x

theorem h645 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m645.Mem u ((D : ℝ)*v645 x) := by simpa only [v645,mul_add,mul_neg] using (round_mem (b := m645) hu (add_mem (h565 hu hx) (h638 hu hx)) (by decide +kernel))

def m646 : Model dimension := ⟨-399439770015582765962830,![-254493780111, -6109136876, 44259917177, 124005316481, -97523812541, -87429644369, 29061234648, 250413631931, -105360956354, -2466297971, 14159405482, 7113671137, 11985470298, -82911961490, -32972015586, 55062113348, 53344149429, -151587345511, 12424791415, 176371550579, -36416209328, -271899218582, 3075204273, 622074638476, -23814250531, -184841364950, 59167695418, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],528⟩

def v646 (x : Fin dimension → ℝ) : ℝ := v566 x+v643 x

theorem h646 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m646.Mem u ((D : ℝ)*v646 x) := by simpa only [v646,mul_add,mul_neg] using (round_mem (b := m646) hu (add_mem (h566 hu hx) (h643 hu hx)) (by decide +kernel))

def m647 : Model dimension := ⟨-59086672750443518167438,![-20045253428, 78182530721, -1523498875, -332482616684, -20853386905, 52948526934, 257083348330, 101555337177, -108026639354, -10291748791, -1861865580, 1925073363, 50014820136, 10902359382, -8922755595, 229771684121, -7014393069, -41021963967, 51848087093, -23191660101, -9854809593, -1134623020554, -404368459, 168343362158, -99375779785, 24305383121, 16011726185, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],767⟩

def v647 (x : Fin dimension → ℝ) : ℝ := -(v644 x)

theorem h647 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m647.Mem u ((D : ℝ)*v647 x) := by simpa only [v647,mul_add,mul_neg] using (round_mem (b := m647) hu (neg_mem (h644 hu hx)) (by decide +kernel))

def m648 : Model dimension := ⟨469983316721243792461550,![335001523521, -80733739598, -57513152900, -5876822335, 252414772304, 95202061896, -182684655332, -189841214916, 207106902399, 5744104663, 16024025266, -7058948691, -27914630194, -93830448420, 32718375892, -128241820603, 60368918689, 150421248533, -28937826299, 199597517440, 36136074917, 633263939416, 3480170904, -617289282850, 55464323083, -209182702330, -58712543502, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],766⟩

def v648 (x : Fin dimension → ℝ) : ℝ := -(v645 x)

theorem h648 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m648.Mem u ((D : ℝ)*v648 x) := by simpa only [v648,mul_add,mul_neg] using (round_mem (b := m648) hu (neg_mem (h645 hu hx)) (by decide +kernel))

def m649 : Model dimension := ⟨-32207943379908264030987,![0, 0, 0, -36411522890, 0, 3371269200, 40771398521, 7811600496, -8962776363, 110335107366, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v649 (x : Fin dimension → ℝ) : ℝ := v154 x*v45 x

theorem h649 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m649.Mem u ((D : ℝ)*v649 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h154 hu hx) (h45 hu hx) (by decide +kernel)

def m650 : Model dimension := ⟨793214644563411369129903,![119787672761, 0, -14731820593, 0, 0, 0, -93801536724, -192383470054, 135474163371, 0, 0, 0, -583571518803, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v650 (x : Fin dimension → ℝ) : ℝ := v159 x*v48 x

theorem h650 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m650.Mem u ((D : ℝ)*v650 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h159 hu hx) (h48 hu hx) (by decide +kernel)

def m651 : Model dimension := ⟨761006701183503105098916,![119787672761, 0, -14731820593, -36411522890, 0, 3371269200, -53030138203, -184571869558, 126511387008, 110335107366, 0, 0, -583571518803, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14⟩

def v651 (x : Fin dimension → ℝ) : ℝ := v649 x+v650 x

theorem h651 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m651.Mem u ((D : ℝ)*v651 x) := by simpa only [v651,mul_add,mul_neg] using (round_mem (b := m651) hu (add_mem (h649 hu hx) (h650 hu hx)) (by decide +kernel))

def m652 : Model dimension := ⟨838185000812420434898983,![128473117535, -12396371979, -5555752132, -14180325527, 78445056127, -56422714621, -84724542654, -94539213955, 201094916596, 110335107366, 0, 0, -583571518803, 0, 0, -59715392437, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],25⟩

def v652 (x : Fin dimension → ℝ) : ℝ := v651 x+v570 x

theorem h652 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m652.Mem u ((D : ℝ)*v652 x) := by simpa only [v652,mul_add,mul_neg] using (round_mem (b := m652) hu (add_mem (h651 hu hx) (h570 hu hx)) (by decide +kernel))

def m653 : Model dimension := ⟨-110978379713488994707554,![-17010252399, 1641319369, 735599383, -123585063822, -29029044786, 19086874923, 151703136877, 12517294838, -57508502088, -14608721737, 0, 0, 77266738895, 0, 0, 7906509291, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],15⟩

def v653 (x : Fin dimension → ℝ) : ℝ := v101 x*v652 x

theorem h653 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m653.Mem u ((D : ℝ)*v653 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h101 hu hx) (h652 hu hx) (by decide +kernel)

def m654 : Model dimension := ⟨-92165296740747135511873,![0, 0, 0, -104194135353, 0, 9647124083, 116670226314, 22353444590, -25647615354, 0, 0, 0, 67806416042, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v654 (x : Fin dimension → ℝ) : ℝ := v154 x*v48 x

theorem h654 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m654.Mem u ((D : ℝ)*v654 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h154 hu hx) (h48 hu hx) (by decide +kernel)

def m655 : Model dimension := ⟨3262807168443337421099079,![492734318581, 0, -60597834603, 0, 0, 0, -385843010503, -791349692654, 557259090481, 0, 0, 0, 0, 0, 0, 0, 0, 0, -795555614242, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],26⟩

def v655 (x : Fin dimension → ℝ) : ℝ := v159 x*v54 x

theorem h655 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m655.Mem u ((D : ℝ)*v655 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h159 hu hx) (h54 hu hx) (by decide +kernel)

def m656 : Model dimension := ⟨3170641871702590285587206,![492734318581, 0, -60597834603, -104194135353, 0, 9647124083, -269172784189, -768996248064, 531611475127, 0, 0, 0, 67806416042, 0, 0, 0, 0, 0, -795555614242, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],35⟩

def v656 (x : Fin dimension → ℝ) : ℝ := v654 x+v655 x

theorem h656 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m656.Mem u ((D : ℝ)*v656 x) := by simpa only [v656,mul_add,mul_neg] using (round_mem (b := m656) hu (add_mem (h654 hu hx) (h655 hu hx)) (by decide +kernel))

def m657 : Model dimension := ⟨3185071093963178102128358,![494358145663, -2317620463, -58882280724, -100037800095, 14666054520, -1531933846, -275098356642, -752163780846, 545555580278, 0, 0, 0, 67806416042, 0, 0, 0, 0, 0, -795555614242, 0, 0, -49266430536, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],39⟩

def v657 (x : Fin dimension → ℝ) : ℝ := v656 x+v576 x

theorem h657 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m657.Mem u ((D : ℝ)*v657 x) := by simpa only [v657,mul_add,mul_neg] using (round_mem (b := m657) hu (add_mem (h656 hu hx) (h576 hu hx)) (by decide +kernel))

def m658 : Model dimension := ⟨444379789083253662419733,![102725231666, 47850305700, 27443975769, 235745654928, 306892281065, -247700248537, -344414115786, 244935183246, 406154571078, 0, 0, 0, 9460322853, 0, 0, 0, 0, 0, -110995587110, 0, 0, -6873631817, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],40⟩

def v658 (x : Fin dimension → ℝ) : ℝ := v106 x*v657 x

theorem h658 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m658.Mem u ((D : ℝ)*v658 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h106 hu hx) (h657 hu hx) (by decide +kernel)

def m659 : Model dimension := ⟨333401409369764667712179,![85714979267, 49491625069, 28179575152, 112160591106, 277863236279, -228613373614, -192710978909, 257452478084, 348646068990, -14608721737, 0, 0, 86727061748, 0, 0, 7906509291, 0, 0, -110995587110, 0, 0, -6873631817, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],55⟩

def v659 (x : Fin dimension → ℝ) : ℝ := v653 x+v658 x

theorem h659 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m659.Mem u ((D : ℝ)*v659 x) := by simpa only [v659,mul_add,mul_neg] using (round_mem (b := m659) hu (add_mem (h653 hu hx) (h658 hu hx)) (by decide +kernel))

def m660 : Model dimension := ⟨-97623939697334779242123,![0, 0, 0, -110365206278, 0, 10218491048, 123580214472, 23677364516, -27166638021, 0, 0, 0, 0, 0, 0, 75534857574, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v660 (x : Fin dimension → ℝ) : ℝ := v154 x*v51 x

theorem h660 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m660.Mem u ((D : ℝ)*v660 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h154 hu hx) (h51 hu hx) (by decide +kernel)

def m661 : Model dimension := ⟨157082333790670606032397,![23721860565, 0, -2917380277, 0, 0, 0, -18575759289, -38098192798, 26828296599, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -536334235234, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v661 (x : Fin dimension → ℝ) : ℝ := v159 x*v57 x

theorem h661 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m661.Mem u ((D : ℝ)*v661 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h159 hu hx) (h57 hu hx) (by decide +kernel)

def m662 : Model dimension := ⟨59458394093335826790274,![23721860565, 0, -2917380277, -110365206278, 0, 10218491048, 105004455183, -14420828282, -338341422, 0, 0, 0, 0, 0, 0, 75534857574, 0, 0, 0, 0, 0, -536334235234, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],13⟩

def v662 (x : Fin dimension → ℝ) : ℝ := v660 x+v661 x

theorem h662 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m662.Mem u ((D : ℝ)*v662 x) := by simpa only [v662,mul_add,mul_neg] using (round_mem (b := m662) hu (add_mem (h660 hu hx) (h661 hu hx)) (by decide +kernel))

def m663 : Model dimension := ⟨362046562603855046296932,![57774344742, -48601686115, 33058661733, -23204730780, 307554662080, -224212069605, -19257828918, 338564615762, 292076673260, 0, 0, 0, 0, 0, 0, 75534857574, 0, 0, 0, 0, 0, -536334235234, 0, 0, -95686398106, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],43⟩

def v663 (x : Fin dimension → ℝ) : ℝ := v662 x+v583 x

theorem h663 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m663.Mem u ((D : ℝ)*v663 x) := by simpa only [v663,mul_add,mul_neg] using (round_mem (b := m663) hu (add_mem (h662 hu hx) (h583 hu hx)) (by decide +kernel))

def m664 : Model dimension := ⟨-364552112390381539035216,![-118900012152, 48938034963, -15758798595, 65832613121, -370922270968, 165132094822, 19391103071, -340907658311, -294097995161, 0, 0, 0, 0, 0, 0, -76057597922, 0, 0, 0, 0, 0, 540045946012, 0, 0, 96348597555, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],52⟩

def v664 (x : Fin dimension → ℝ) : ℝ := v111 x*v663 x

theorem h664 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m664.Mem u ((D : ℝ)*v664 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h663 hu hx) (by decide +kernel)

def m665 : Model dimension := ⟨-31150703020616871323037,![-33185032885, 98429660032, 12420776557, 177993204227, -93059034689, -63481278792, -173319875838, -83455180227, 54548073829, -14608721737, 0, 0, 86727061748, 0, 0, -68151088631, 0, 0, -110995587110, 0, 0, 533172314195, 0, 0, 96348597555, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],107⟩

def v665 (x : Fin dimension → ℝ) : ℝ := v659 x+v664 x

theorem h665 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m665.Mem u ((D : ℝ)*v665 x) := by simpa only [v665,mul_add,mul_neg] using (round_mem (b := m665) hu (add_mem (h659 hu hx) (h664 hu hx)) (by decide +kernel))

def m666 : Model dimension := ⟨263564869686863258270489,![0, 0, 0, 297963709525, 0, -27587856728, -333641555793, -63924089855, 73344421790, 0, 118480205425, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],21⟩

def v666 (x : Fin dimension → ℝ) : ℝ := v154 x*v46 x

theorem h666 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m666.Mem u ((D : ℝ)*v666 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h154 hu hx) (h46 hu hx) (by decide +kernel)

def m667 : Model dimension := ⟨81104390591220510721395,![12248016683, 0, -1506295099, 0, 0, 0, -9590993465, -19670771594, 13851924616, 0, 0, 0, 0, -567524063885, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v667 (x : Fin dimension → ℝ) : ℝ := v159 x*v49 x

theorem h667 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m667.Mem u ((D : ℝ)*v667 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h159 hu hx) (h49 hu hx) (by decide +kernel)

def m668 : Model dimension := ⟨344669260278083768991884,![12248016683, 0, -1506295099, 297963709525, 0, -27587856728, -343232549258, -83594861449, 87196346406, 0, 118480205425, 0, 0, -567524063885, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],24⟩

def v668 (x : Fin dimension → ℝ) : ℝ := v666 x+v667 x

theorem h668 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m668.Mem u ((D : ℝ)*v668 x) := by simpa only [v668,mul_add,mul_neg] using (round_mem (b := m668) hu (add_mem (h666 hu hx) (h667 hu hx)) (by decide +kernel))

def m669 : Model dimension := ⟨358358126710612624654994,![13788526049, -2198704572, 121234610, 301906785400, 13913546953, -38193323056, -348854083696, -67626059298, 100424986834, 0, 118480205425, 0, 0, -567524063885, 0, 0, -60243945103, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],28⟩

def v669 (x : Fin dimension → ℝ) : ℝ := v668 x+v590 x

theorem h669 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m669.Mem u ((D : ℝ)*v669 x) := by simpa only [v669,mul_add,mul_neg] using (round_mem (b := m669) hu (add_mem (h668 hu hx) (h590 hu hx)) (by decide +kernel))

def m670 : Model dimension := ⟨-47447764182080850338998,![-1825645028, 291115530, -16051851, -93613775592, -9812695854, 10023369763, 106252584699, 8953906930, -26500280006, 0, -15687158817, 0, 0, 75142004447, 0, 0, 7976491358, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v670 (x : Fin dimension → ℝ) : ℝ := v101 x*v669 x

theorem h670 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m670.Mem u ((D : ℝ)*v670 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h101 hu hx) (h669 hu hx) (by decide +kernel)

def m671 : Model dimension := ⟨-9423691654018282802584,![0, 0, 0, -10653613002, 0, 986396463, 11929264885, 2285588792, -2622410249, 0, 0, 0, 0, 65941828122, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v671 (x : Fin dimension → ℝ) : ℝ := v154 x*v49 x

theorem h671 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m671.Mem u ((D : ℝ)*v671 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h154 hu hx) (h49 hu hx) (by decide +kernel)

end ABCFlow.KAM.CoreIAffineScaled

