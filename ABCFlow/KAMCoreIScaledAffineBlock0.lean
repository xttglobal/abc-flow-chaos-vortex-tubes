/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIAffineInit

import ABCFlow.RationalAffineScaled

set_option autoImplicit false

set_option maxRecDepth 65536

set_option maxHeartbeats 4000000

set_option linter.unusedVariables false

noncomputable section

namespace ABCFlow.KAM.CoreIAffineScaled

open RationalAffineArithmetic CoreIAffine

def D : ℚ := 1208925819614629174706176

def m0 : Model dimension := scale D (seed 0)

def v0 (x : Fin dimension → ℝ) : ℝ := x 0

theorem h0 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m0.Mem u ((D : ℝ)*v0 x) := by exact scale_mem D (hx 0)

def m1 : Model dimension := scale D (seed 1)

def v1 (x : Fin dimension → ℝ) : ℝ := x 1

theorem h1 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m1.Mem u ((D : ℝ)*v1 x) := by exact scale_mem D (hx 1)

def m2 : Model dimension := scale D (seed 2)

def v2 (x : Fin dimension → ℝ) : ℝ := x 2

theorem h2 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m2.Mem u ((D : ℝ)*v2 x) := by exact scale_mem D (hx 2)

def m3 : Model dimension := scale D (seed 3)

def v3 (x : Fin dimension → ℝ) : ℝ := x 3

theorem h3 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m3.Mem u ((D : ℝ)*v3 x) := by exact scale_mem D (hx 3)

def m4 : Model dimension := scale D (seed 4)

def v4 (x : Fin dimension → ℝ) : ℝ := x 4

theorem h4 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m4.Mem u ((D : ℝ)*v4 x) := by exact scale_mem D (hx 4)

def m5 : Model dimension := scale D (seed 5)

def v5 (x : Fin dimension → ℝ) : ℝ := x 5

theorem h5 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m5.Mem u ((D : ℝ)*v5 x) := by exact scale_mem D (hx 5)

def m6 : Model dimension := scale D (seed 6)

def v6 (x : Fin dimension → ℝ) : ℝ := x 6

theorem h6 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m6.Mem u ((D : ℝ)*v6 x) := by exact scale_mem D (hx 6)

def m7 : Model dimension := scale D (seed 7)

def v7 (x : Fin dimension → ℝ) : ℝ := x 7

theorem h7 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m7.Mem u ((D : ℝ)*v7 x) := by exact scale_mem D (hx 7)

def m8 : Model dimension := scale D (seed 8)

def v8 (x : Fin dimension → ℝ) : ℝ := x 8

theorem h8 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m8.Mem u ((D : ℝ)*v8 x) := by exact scale_mem D (hx 8)

def m9 : Model dimension := ⟨688797322586338306318393,![0, 0, 0, 0, 115707400355, 0, 0, 0, 110011602311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v9 (x : Fin dimension → ℝ) : ℝ := v4 x*v8 x

theorem h9 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m9.Mem u ((D : ℝ)*v9 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h4 hu hx) (h8 hu hx) (by decide +kernel)

def m10 : Model dimension := ⟨-603964050672125116919978,![0, 0, 0, 0, 0, -85160766059, 0, 146483301402, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v10 (x : Fin dimension → ℝ) : ℝ := v7 x*v5 x

theorem h10 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m10.Mem u ((D : ℝ)*v10 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h7 hu hx) (h5 hu hx) (by decide +kernel)

def m11 : Model dimension := ⟨603964050672125116919978,![0, 0, 0, 0, 0, 85160766059, 0, -146483301402, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v11 (x : Fin dimension → ℝ) : ℝ := -(v10 x)

theorem h11 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m11.Mem u ((D : ℝ)*v11 x) := by simpa only [v11,mul_add,mul_neg] using (round_mem (b := m11) hu (neg_mem (h10 hu hx)) (by decide +kernel))

def m12 : Model dimension := ⟨1292761373258463423238371,![0, 0, 0, 0, 115707400355, 85160766059, 0, -146483301402, 110011602311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v12 (x : Fin dimension → ℝ) : ℝ := v9 x+v11 x

theorem h12 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m12.Mem u ((D : ℝ)*v12 x) := by simpa only [v12,mul_add,mul_neg] using (round_mem (b := m12) hu (add_mem (h9 hu hx) (h11 hu hx)) (by decide +kernel))

def m13 : Model dimension := ⟨-485580236440063444010347,![0, 0, -130046334689, 0, 0, 0, 0, 117770910454, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v13 (x : Fin dimension → ℝ) : ℝ := v7 x*v2 x

theorem h13 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m13.Mem u ((D : ℝ)*v13 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h7 hu hx) (h2 hu hx) (by decide +kernel)

def m14 : Model dimension := ⟨235945014787922491996252,![0, 157366923972, 0, 0, 0, 0, 0, 0, 37684073795, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v14 (x : Fin dimension → ℝ) : ℝ := v1 x*v8 x

theorem h14 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m14.Mem u ((D : ℝ)*v14 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h1 hu hx) (h8 hu hx) (by decide +kernel)

def m15 : Model dimension := ⟨-235945014787922491996252,![0, -157366923972, 0, 0, 0, 0, 0, 0, -37684073795, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v15 (x : Fin dimension → ℝ) : ℝ := -(v14 x)

theorem h15 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m15.Mem u ((D : ℝ)*v15 x) := by simpa only [v15,mul_add,mul_neg] using (round_mem (b := m15) hu (neg_mem (h14 hu hx)) (by decide +kernel))

def m16 : Model dimension := ⟨-721525251227985936006599,![0, -157366923972, -130046334689, 0, 0, 0, 0, 117770910454, -37684073795, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v16 (x : Fin dimension → ℝ) : ℝ := v13 x+v15 x

theorem h16 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m16.Mem u ((D : ℝ)*v16 x) := by simpa only [v16,mul_add,mul_neg] using (round_mem (b := m16) hu (add_mem (h13 hu hx) (h15 hu hx)) (by decide +kernel))

def m17 : Model dimension := ⟨229972922581047288976619,![0, 153383751108, 0, 0, 0, 32426880769, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v17 (x : Fin dimension → ℝ) : ℝ := v1 x*v5 x

theorem h17 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m17.Mem u ((D : ℝ)*v17 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h1 hu hx) (h5 hu hx) (by decide +kernel)

def m18 : Model dimension := ⟨539768159267151490874408,![0, 0, 144558747303, 0, 90672783495, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v18 (x : Fin dimension → ℝ) : ℝ := v4 x*v2 x

theorem h18 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m18.Mem u ((D : ℝ)*v18 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h4 hu hx) (h2 hu hx) (by decide +kernel)

def m19 : Model dimension := ⟨-539768159267151490874408,![0, 0, -144558747303, 0, -90672783495, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v19 (x : Fin dimension → ℝ) : ℝ := -(v18 x)

theorem h19 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m19.Mem u ((D : ℝ)*v19 x) := by simpa only [v19,mul_add,mul_neg] using (round_mem (b := m19) hu (neg_mem (h18 hu hx)) (by decide +kernel))

def m20 : Model dimension := ⟨-309795236686104201897789,![0, 153383751108, -144558747303, 0, -90672783495, 32426880769, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v20 (x : Fin dimension → ℝ) : ℝ := v17 x+v19 x

theorem h20 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m20.Mem u ((D : ℝ)*v20 x) := by simpa only [v20,mul_add,mul_neg] using (round_mem (b := m20) hu (add_mem (h17 hu hx) (h19 hu hx)) (by decide +kernel))

def m21 : Model dimension := ⟨79417167509358375722502,![0, 0, 0, 0, 0, 11198061898, 135426931872, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v21 (x : Fin dimension → ℝ) : ℝ := v6 x*v5 x

theorem h21 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m21.Mem u ((D : ℝ)*v21 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h6 hu hx) (h5 hu hx) (by decide +kernel)

def m22 : Model dimension := ⟨186399589306556303510540,![0, 0, 0, 120945098983, 0, 0, 0, 0, 29770901857, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v22 (x : Fin dimension → ℝ) : ℝ := v3 x*v8 x

theorem h22 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m22.Mem u ((D : ℝ)*v22 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h3 hu hx) (h8 hu hx) (by decide +kernel)

def m23 : Model dimension := ⟨-186399589306556303510540,![0, 0, 0, -120945098983, 0, 0, 0, 0, -29770901857, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v23 (x : Fin dimension → ℝ) : ℝ := -(v22 x)

theorem h23 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m23.Mem u ((D : ℝ)*v23 x) := by simpa only [v23,mul_add,mul_neg] using (round_mem (b := m23) hu (neg_mem (h22 hu hx)) (by decide +kernel))

def m24 : Model dimension := ⟨-106982421797197927788038,![0, 0, 0, -120945098983, 0, 11198061898, 135426931872, 0, -29770901857, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v24 (x : Fin dimension → ℝ) : ℝ := v21 x+v23 x

theorem h24 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m24.Mem u ((D : ℝ)*v24 x) := by simpa only [v24,mul_add,mul_neg] using (round_mem (b := m24) hu (add_mem (h21 hu hx) (h23 hu hx)) (by decide +kernel))

def m25 : Model dimension := ⟨984587770275472398848763,![139045560386, 0, 0, 0, 0, 0, 0, 0, 157253918784, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v25 (x : Fin dimension → ℝ) : ℝ := v0 x*v8 x

theorem h25 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m25.Mem u ((D : ℝ)*v25 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h0 hu hx) (h8 hu hx) (by decide +kernel)

def m26 : Model dimension := ⟨63850500594660955999018,![0, 0, 17100209084, 0, 0, 0, 108881714939, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v26 (x : Fin dimension → ℝ) : ℝ := v6 x*v2 x

theorem h26 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m26.Mem u ((D : ℝ)*v26 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h6 hu hx) (h2 hu hx) (by decide +kernel)

def m27 : Model dimension := ⟨-63850500594660955999018,![0, 0, -17100209084, 0, 0, 0, -108881714939, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v27 (x : Fin dimension → ℝ) : ℝ := -(v26 x)

theorem h27 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m27.Mem u ((D : ℝ)*v27 x) := by simpa only [v27,mul_add,mul_neg] using (round_mem (b := m27) hu (neg_mem (h26 hu hx)) (by decide +kernel))

def m28 : Model dimension := ⟨920737269680811442849745,![139045560386, 0, -17100209084, 0, 0, 0, -108881714939, 0, 157253918784, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v28 (x : Fin dimension → ℝ) : ℝ := v25 x+v27 x

theorem h28 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m28.Mem u ((D : ℝ)*v28 x) := by simpa only [v28,mul_add,mul_neg] using (round_mem (b := m28) hu (add_mem (h25 hu hx) (h27 hu hx)) (by decide +kernel))

def m29 : Model dimension := ⟨146069910420625193541685,![0, 0, 39119912700, 94777246238, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v29 (x : Fin dimension → ℝ) : ℝ := v3 x*v2 x

theorem h29 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m29.Mem u ((D : ℝ)*v29 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h3 hu hx) (h2 hu hx) (by decide +kernel)

def m30 : Model dimension := ⟨959666502262532935846124,![135526126384, 0, 0, 0, 0, 135315892400, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v30 (x : Fin dimension → ℝ) : ℝ := v0 x*v5 x

theorem h30 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m30.Mem u ((D : ℝ)*v30 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h0 hu hx) (h5 hu hx) (by decide +kernel)

def m31 : Model dimension := ⟨-959666502262532935846124,![-135526126384, 0, 0, 0, 0, -135315892400, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v31 (x : Fin dimension → ℝ) : ℝ := -(v30 x)

theorem h31 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m31.Mem u ((D : ℝ)*v31 x) := by simpa only [v31,mul_add,mul_neg] using (round_mem (b := m31) hu (neg_mem (h30 hu hx)) (by decide +kernel))

def m32 : Model dimension := ⟨-813596591841907742304439,![-135526126384, 0, 39119912700, 94777246238, 0, -135315892400, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v32 (x : Fin dimension → ℝ) : ℝ := v29 x+v31 x

theorem h32 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m32.Mem u ((D : ℝ)*v32 x) := by simpa only [v32,mul_add,mul_neg] using (round_mem (b := m32) hu (add_mem (h29 hu hx) (h31 hu hx)) (by decide +kernel))

def m33 : Model dimension := ⟨-164709386243394439601239,![0, 0, 0, -106871442672, 0, 0, 0, 39948031082, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v33 (x : Fin dimension → ℝ) : ℝ := v3 x*v7 x

theorem h33 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m33.Mem u ((D : ℝ)*v33 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h3 hu hx) (h7 hu hx) (by decide +kernel)

def m34 : Model dimension := ⟨80032826001776098975985,![0, 0, 0, 0, 13444288960, 0, 136476789772, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v34 (x : Fin dimension → ℝ) : ℝ := v6 x*v4 x

theorem h34 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m34.Mem u ((D : ℝ)*v34 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h6 hu hx) (h4 hu hx) (by decide +kernel)

def m35 : Model dimension := ⟨-80032826001776098975985,![0, 0, 0, 0, -13444288960, 0, -136476789772, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v35 (x : Fin dimension → ℝ) : ℝ := -(v34 x)

theorem h35 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m35.Mem u ((D : ℝ)*v35 x) := by simpa only [v35,mul_add,mul_neg] using (round_mem (b := m35) hu (neg_mem (h34 hu hx)) (by decide +kernel))

def m36 : Model dimension := ⟨-244742212245170538577224,![0, 0, 0, -106871442672, -13444288960, 0, -136476789772, 39948031082, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v36 (x : Fin dimension → ℝ) : ℝ := v33 x+v35 x

theorem h36 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m36.Mem u ((D : ℝ)*v36 x) := by simpa only [v36,mul_add,mul_neg] using (round_mem (b := m36) hu (add_mem (h33 hu hx) (h35 hu hx)) (by decide +kernel))

def m37 : Model dimension := ⟨27414953129614305057882,![0, 18284797620, 0, 0, 0, 0, 46749627394, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v37 (x : Fin dimension → ℝ) : ℝ := v6 x*v1 x

theorem h37 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m37.Mem u ((D : ℝ)*v37 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h6 hu hx) (h1 hu hx) (by decide +kernel)

def m38 : Model dimension := ⟨-870017192356127157444787,![-122865661862, 0, 0, 0, 0, 0, 0, 211010887935, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v38 (x : Fin dimension → ℝ) : ℝ := v0 x*v7 x

theorem h38 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m38.Mem u ((D : ℝ)*v38 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h0 hu hx) (h7 hu hx) (by decide +kernel)

def m39 : Model dimension := ⟨870017192356127157444787,![122865661862, 0, 0, 0, 0, 0, 0, -211010887935, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v39 (x : Fin dimension → ℝ) : ℝ := -(v38 x)

theorem h39 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m39.Mem u ((D : ℝ)*v39 x) := by simpa only [v39,mul_add,mul_neg] using (round_mem (b := m39) hu (neg_mem (h38 hu hx)) (by decide +kernel))

def m40 : Model dimension := ⟨897432145485741462502669,![122865661862, 18284797620, 0, 0, 0, 0, 46749627394, -211010887935, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v40 (x : Fin dimension → ℝ) : ℝ := v37 x+v39 x

theorem h40 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m40.Mem u ((D : ℝ)*v40 x) := by simpa only [v40,mul_add,mul_neg] using (round_mem (b := m40) hu (add_mem (h37 hu hx) (h39 hu hx)) (by decide +kernel))

def m41 : Model dimension := ⟨967106037699718084273189,![136576753260, 0, 0, 0, 162459001829, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v41 (x : Fin dimension → ℝ) : ℝ := v0 x*v4 x

theorem h41 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m41.Mem u ((D : ℝ)*v41 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h0 hu hx) (h4 hu hx) (by decide +kernel)

def m42 : Model dimension := ⟨62716810526670289748687,![0, 41829879571, 0, 40693710138, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v42 (x : Fin dimension → ℝ) : ℝ := v3 x*v1 x

theorem h42 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m42.Mem u ((D : ℝ)*v42 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h3 hu hx) (h1 hu hx) (by decide +kernel)

def m43 : Model dimension := ⟨-62716810526670289748687,![0, -41829879571, 0, -40693710138, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v43 (x : Fin dimension → ℝ) : ℝ := -(v42 x)

theorem h43 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m43.Mem u ((D : ℝ)*v43 x) := by simpa only [v43,mul_add,mul_neg] using (round_mem (b := m43) hu (neg_mem (h42 hu hx)) (by decide +kernel))

def m44 : Model dimension := ⟨904389227173047794524502,![136576753260, -41829879571, 0, -40693710138, 162459001829, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v44 (x : Fin dimension → ℝ) : ℝ := v41 x+v43 x

theorem h44 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m44.Mem u ((D : ℝ)*v44 x) := by simpa only [v44,mul_add,mul_neg] using (round_mem (b := m44) hu (add_mem (h41 hu hx) (h43 hu hx)) (by decide +kernel))

def m45 : Model dimension := scale D (seed 9)

def v45 (x : Fin dimension → ℝ) : ℝ := x 9

theorem h45 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m45.Mem u ((D : ℝ)*v45 x) := by exact scale_mem D (hx 9)

def m46 : Model dimension := scale D (seed 10)

def v46 (x : Fin dimension → ℝ) : ℝ := x 10

theorem h46 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m46.Mem u ((D : ℝ)*v46 x) := by exact scale_mem D (hx 10)

def m47 : Model dimension := scale D (seed 11)

def v47 (x : Fin dimension → ℝ) : ℝ := x 11

theorem h47 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m47.Mem u ((D : ℝ)*v47 x) := by exact scale_mem D (hx 11)

def m48 : Model dimension := scale D (seed 12)

def v48 (x : Fin dimension → ℝ) : ℝ := x 12

theorem h48 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m48.Mem u ((D : ℝ)*v48 x) := by exact scale_mem D (hx 12)

def m49 : Model dimension := scale D (seed 13)

def v49 (x : Fin dimension → ℝ) : ℝ := x 13

theorem h49 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m49.Mem u ((D : ℝ)*v49 x) := by exact scale_mem D (hx 13)

def m50 : Model dimension := scale D (seed 14)

def v50 (x : Fin dimension → ℝ) : ℝ := x 14

theorem h50 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m50.Mem u ((D : ℝ)*v50 x) := by exact scale_mem D (hx 14)

def m51 : Model dimension := scale D (seed 15)

def v51 (x : Fin dimension → ℝ) : ℝ := x 15

theorem h51 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m51.Mem u ((D : ℝ)*v51 x) := by exact scale_mem D (hx 15)

def m52 : Model dimension := scale D (seed 16)

def v52 (x : Fin dimension → ℝ) : ℝ := x 16

theorem h52 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m52.Mem u ((D : ℝ)*v52 x) := by exact scale_mem D (hx 16)

def m53 : Model dimension := scale D (seed 17)

def v53 (x : Fin dimension → ℝ) : ℝ := x 17

theorem h53 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m53.Mem u ((D : ℝ)*v53 x) := by exact scale_mem D (hx 17)

def m54 : Model dimension := scale D (seed 18)

def v54 (x : Fin dimension → ℝ) : ℝ := x 18

theorem h54 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m54.Mem u ((D : ℝ)*v54 x) := by exact scale_mem D (hx 18)

def m55 : Model dimension := scale D (seed 19)

def v55 (x : Fin dimension → ℝ) : ℝ := x 19

theorem h55 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m55.Mem u ((D : ℝ)*v55 x) := by exact scale_mem D (hx 19)

def m56 : Model dimension := scale D (seed 20)

def v56 (x : Fin dimension → ℝ) : ℝ := x 20

theorem h56 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m56.Mem u ((D : ℝ)*v56 x) := by exact scale_mem D (hx 20)

def m57 : Model dimension := scale D (seed 21)

def v57 (x : Fin dimension → ℝ) : ℝ := x 21

theorem h57 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m57.Mem u ((D : ℝ)*v57 x) := by exact scale_mem D (hx 21)

def m58 : Model dimension := scale D (seed 22)

def v58 (x : Fin dimension → ℝ) : ℝ := x 22

theorem h58 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m58.Mem u ((D : ℝ)*v58 x) := by exact scale_mem D (hx 22)

def m59 : Model dimension := scale D (seed 23)

def v59 (x : Fin dimension → ℝ) : ℝ := x 23

theorem h59 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m59.Mem u ((D : ℝ)*v59 x) := by exact scale_mem D (hx 23)

def m60 : Model dimension := scale D (seed 24)

def v60 (x : Fin dimension → ℝ) : ℝ := x 24

theorem h60 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m60.Mem u ((D : ℝ)*v60 x) := by exact scale_mem D (hx 24)

def m61 : Model dimension := scale D (seed 25)

def v61 (x : Fin dimension → ℝ) : ℝ := x 25

theorem h61 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m61.Mem u ((D : ℝ)*v61 x) := by exact scale_mem D (hx 25)

def m62 : Model dimension := scale D (seed 26)

def v62 (x : Fin dimension → ℝ) : ℝ := x 26

theorem h62 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m62.Mem u ((D : ℝ)*v62 x) := by exact scale_mem D (hx 26)

def m63 : Model dimension := scale D (seed 27)

def v63 (x : Fin dimension → ℝ) : ℝ := x 27

theorem h63 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m63.Mem u ((D : ℝ)*v63 x) := by exact scale_mem D (hx 27)

def m64 : Model dimension := scale D (seed 28)

def v64 (x : Fin dimension → ℝ) : ℝ := x 28

theorem h64 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m64.Mem u ((D : ℝ)*v64 x) := by exact scale_mem D (hx 28)

def m65 : Model dimension := scale D (seed 29)

def v65 (x : Fin dimension → ℝ) : ℝ := x 29

theorem h65 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m65.Mem u ((D : ℝ)*v65 x) := by exact scale_mem D (hx 29)

def m66 : Model dimension := scale D (seed 30)

def v66 (x : Fin dimension → ℝ) : ℝ := x 30

theorem h66 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m66.Mem u ((D : ℝ)*v66 x) := by exact scale_mem D (hx 30)

def m67 : Model dimension := scale D (seed 31)

def v67 (x : Fin dimension → ℝ) : ℝ := x 31

theorem h67 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m67.Mem u ((D : ℝ)*v67 x) := by exact scale_mem D (hx 31)

def m68 : Model dimension := scale D (seed 32)

def v68 (x : Fin dimension → ℝ) : ℝ := x 32

theorem h68 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m68.Mem u ((D : ℝ)*v68 x) := by exact scale_mem D (hx 32)

def m69 : Model dimension := scale D (seed 33)

def v69 (x : Fin dimension → ℝ) : ℝ := x 33

theorem h69 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m69.Mem u ((D : ℝ)*v69 x) := by exact scale_mem D (hx 33)

def m70 : Model dimension := scale D (seed 34)

def v70 (x : Fin dimension → ℝ) : ℝ := x 34

theorem h70 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m70.Mem u ((D : ℝ)*v70 x) := by exact scale_mem D (hx 34)

def m71 : Model dimension := scale D (seed 35)

def v71 (x : Fin dimension → ℝ) : ℝ := x 35

theorem h71 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m71.Mem u ((D : ℝ)*v71 x) := by exact scale_mem D (hx 35)

def m72 : Model dimension := scale D (seed 36)

def v72 (x : Fin dimension → ℝ) : ℝ := x 36

theorem h72 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m72.Mem u ((D : ℝ)*v72 x) := by exact scale_mem D (hx 36)

def m73 : Model dimension := scale D (seed 37)

def v73 (x : Fin dimension → ℝ) : ℝ := x 37

theorem h73 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m73.Mem u ((D : ℝ)*v73 x) := by exact scale_mem D (hx 37)

def m74 : Model dimension := scale D (seed 38)

def v74 (x : Fin dimension → ℝ) : ℝ := x 38

theorem h74 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m74.Mem u ((D : ℝ)*v74 x) := by exact scale_mem D (hx 38)

def m75 : Model dimension := scale D (seed 39)

def v75 (x : Fin dimension → ℝ) : ℝ := x 39

theorem h75 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m75.Mem u ((D : ℝ)*v75 x) := by exact scale_mem D (hx 39)

def m76 : Model dimension := scale D (seed 40)

def v76 (x : Fin dimension → ℝ) : ℝ := x 40

theorem h76 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m76.Mem u ((D : ℝ)*v76 x) := by exact scale_mem D (hx 40)

def m77 : Model dimension := scale D (seed 41)

def v77 (x : Fin dimension → ℝ) : ℝ := x 41

theorem h77 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m77.Mem u ((D : ℝ)*v77 x) := by exact scale_mem D (hx 41)

def m78 : Model dimension := scale D (seed 42)

def v78 (x : Fin dimension → ℝ) : ℝ := x 42

theorem h78 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m78.Mem u ((D : ℝ)*v78 x) := by exact scale_mem D (hx 42)

def m79 : Model dimension := scale D (seed 43)

def v79 (x : Fin dimension → ℝ) : ℝ := x 43

theorem h79 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m79.Mem u ((D : ℝ)*v79 x) := by exact scale_mem D (hx 43)

def m80 : Model dimension := scale D (seed 44)

def v80 (x : Fin dimension → ℝ) : ℝ := x 44

theorem h80 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m80.Mem u ((D : ℝ)*v80 x) := by exact scale_mem D (hx 44)

def m81 : Model dimension := scale D (seed 45)

def v81 (x : Fin dimension → ℝ) : ℝ := x 45

theorem h81 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m81.Mem u ((D : ℝ)*v81 x) := by exact scale_mem D (hx 45)

def m82 : Model dimension := scale D (seed 46)

def v82 (x : Fin dimension → ℝ) : ℝ := x 46

theorem h82 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m82.Mem u ((D : ℝ)*v82 x) := by exact scale_mem D (hx 46)

def m83 : Model dimension := scale D (seed 47)

def v83 (x : Fin dimension → ℝ) : ℝ := x 47

theorem h83 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m83.Mem u ((D : ℝ)*v83 x) := by exact scale_mem D (hx 47)

def m84 : Model dimension := scale D (seed 48)

def v84 (x : Fin dimension → ℝ) : ℝ := x 48

theorem h84 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m84.Mem u ((D : ℝ)*v84 x) := by exact scale_mem D (hx 48)

def m85 : Model dimension := scale D (seed 49)

def v85 (x : Fin dimension → ℝ) : ℝ := x 49

theorem h85 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m85.Mem u ((D : ℝ)*v85 x) := by exact scale_mem D (hx 49)

def m86 : Model dimension := scale D (seed 50)

def v86 (x : Fin dimension → ℝ) : ℝ := x 50

theorem h86 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m86.Mem u ((D : ℝ)*v86 x) := by exact scale_mem D (hx 50)

def m87 : Model dimension := scale D (seed 51)

def v87 (x : Fin dimension → ℝ) : ℝ := x 51

theorem h87 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m87.Mem u ((D : ℝ)*v87 x) := by exact scale_mem D (hx 51)

def m88 : Model dimension := scale D (seed 52)

def v88 (x : Fin dimension → ℝ) : ℝ := x 52

theorem h88 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m88.Mem u ((D : ℝ)*v88 x) := by exact scale_mem D (hx 52)

def m89 : Model dimension := scale D (seed 53)

def v89 (x : Fin dimension → ℝ) : ℝ := x 53

theorem h89 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m89.Mem u ((D : ℝ)*v89 x) := by exact scale_mem D (hx 53)

def m90 : Model dimension := scale D (seed 54)

def v90 (x : Fin dimension → ℝ) : ℝ := x 54

theorem h90 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m90.Mem u ((D : ℝ)*v90 x) := by exact scale_mem D (hx 54)

def m91 : Model dimension := scale D (seed 55)

def v91 (x : Fin dimension → ℝ) : ℝ := x 55

theorem h91 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m91.Mem u ((D : ℝ)*v91 x) := by exact scale_mem D (hx 55)

def m92 : Model dimension := scale D (seed 56)

def v92 (x : Fin dimension → ℝ) : ℝ := x 56

theorem h92 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m92.Mem u ((D : ℝ)*v92 x) := by exact scale_mem D (hx 56)

def m93 : Model dimension := constant (0)

def v93 (x : Fin dimension → ℝ) : ℝ := (0 : ℝ)

theorem h93 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m93.Mem u ((D : ℝ)*v93 x) := by norm_num [m93,v93,Model.Mem,Model.eval,constant,linear,D]

def m94 : Model dimension := constant (1208925819614629174706176)

def v94 (x : Fin dimension → ℝ) : ℝ := (1 : ℝ)

theorem h94 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m94.Mem u ((D : ℝ)*v94 x) := by norm_num [m94,v94,Model.Mem,Model.eval,constant,linear,D]

def m95 : Model dimension := ⟨-244742212245168967385088,![0, 0, 0, -158800623947, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v95 (x : Fin dimension → ℝ) : ℝ := -(v3 x)

theorem h95 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m95.Mem u ((D : ℝ)*v95 x) := by simpa only [v95,mul_add,mul_neg] using (round_mem (b := m95) hu (neg_mem (h3 hu hx)) (by decide +kernel))

def m96 : Model dimension := ⟨-897432145485741998735360,![0, 0, 0, 0, 0, -126540659019, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v96 (x : Fin dimension → ℝ) : ℝ := -(v5 x)

theorem h96 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m96.Mem u ((D : ℝ)*v96 x) := by simpa only [v96,mul_add,mul_neg] using (round_mem (b := m96) hu (neg_mem (h5 hu hx)) (by decide +kernel))

def m97 : Model dimension := ⟨-261714385831577363233700,![0, 0, 0, -169812993781, -23424501881, -17240457556, 0, 29654960346, -22271410276, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v97 (x : Fin dimension → ℝ) : ℝ := v95 x*v12 x

theorem h97 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m97.Mem u ((D : ℝ)*v97 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h95 hu hx) (h12 hu hx) (by decide +kernel)

def m98 : Model dimension := ⟨-80032826001773243135308,![0, 0, 0, -90478210346, -13444288960, 8377194350, 101311971559, 0, -22271410277, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v98 (x : Fin dimension → ℝ) : ℝ := v4 x*v24 x

theorem h98 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m98.Mem u ((D : ℝ)*v98 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h4 hu hx) (h24 hu hx) (by decide +kernel)

def m99 : Model dimension := ⟨-341747211833350606369008,![0, 0, 0, -260291204127, -36868790841, -8863263206, 101311971559, 29654960346, -44542820553, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],7⟩

def v99 (x : Fin dimension → ℝ) : ℝ := v97 x+v98 x

theorem h99 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m99.Mem u ((D : ℝ)*v99 x) := by simpa only [v99,mul_add,mul_neg] using (round_mem (b := m99) hu (add_mem (h97 hu hx) (h98 hu hx)) (by decide +kernel))

def m100 : Model dimension := ⟨181681559829804120098392,![0, 0, 0, 79334783435, 9980212921, 25617651906, 101311971559, -29654960346, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v100 (x : Fin dimension → ℝ) : ℝ := v96 x*v36 x

theorem h100 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m100.Mem u ((D : ℝ)*v100 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h96 hu hx) (h36 hu hx) (by decide +kernel)

def m101 : Model dimension := ⟨-160065652003546486270616,![0, 0, 0, -180956420692, -26888577920, 16754388700, 202623943118, 0, -44542820553, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v101 (x : Fin dimension → ℝ) : ℝ := v99 x+v100 x

theorem h101 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m101.Mem u ((D : ℝ)*v101 x) := by simpa only [v101,mul_add,mul_neg] using (round_mem (b := m101) hu (add_mem (h99 hu hx) (h100 hu hx)) (by decide +kernel))

def m102 : Model dimension := ⟨146069910420624217454771,![0, 31858306343, 26327361969, 94777246238, 0, 0, 0, -23842251274, 7628990495, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v102 (x : Fin dimension → ℝ) : ℝ := v95 x*v16 x

theorem h102 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m102.Mem u ((D : ℝ)*v102 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h95 hu hx) (h16 hu hx) (by decide +kernel)

def m103 : Model dimension := ⟨688797322586337343735278,![104019043070, 0, -12792550731, 0, 115707400355, 0, -81453674352, 0, 117640592807, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v103 (x : Fin dimension → ℝ) : ℝ := v4 x*v28 x

theorem h103 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m103.Mem u ((D : ℝ)*v103 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h4 hu hx) (h28 hu hx) (by decide +kernel)

def m104 : Model dimension := ⟨834867233006961561190049,![104019043070, 31858306343, 13534811238, 94777246238, 115707400355, 0, -81453674352, -23842251274, 125269583302, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],7⟩

def v104 (x : Fin dimension → ℝ) : ℝ := v102 x+v103 x

theorem h104 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m104.Mem u ((D : ℝ)*v104 x) := by simpa only [v104,mul_add,mul_neg] using (round_mem (b := m104) hu (add_mem (h102 hu hx) (h103 hu hx)) (by decide +kernel))

def m105 : Model dimension := ⟨-666198407448916048277332,![-91207907667, -13573508723, 0, 0, 0, -93935999440, -34704046958, 156641500089, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v105 (x : Fin dimension → ℝ) : ℝ := v96 x*v40 x

theorem h105 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m105.Mem u ((D : ℝ)*v105 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h96 hu hx) (h40 hu hx) (by decide +kernel)

def m106 : Model dimension := ⟨168668825558045512912717,![12811135403, 18284797620, 13534811238, 94777246238, 115707400355, -93935999440, -116157721310, 132799248815, 125269583302, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v106 (x : Fin dimension → ℝ) : ℝ := v104 x+v105 x

theorem h106 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m106.Mem u ((D : ℝ)*v106 x) := by simpa only [v106,mul_add,mul_neg] using (round_mem (b := m106) hu (add_mem (h104 hu hx) (h105 hu hx)) (by decide +kernel))

def m107 : Model dimension := ⟨62716810526672430030960,![0, -31051928877, 29265342042, 40693710138, 18356343510, -6564692727, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v107 (x : Fin dimension → ℝ) : ℝ := v95 x*v20 x

theorem h107 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m107.Mem u ((D : ℝ)*v107 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h95 hu hx) (h20 hu hx) (by decide +kernel)

def m108 : Model dimension := ⟨-608646106310378895916045,![-101386178303, 0, 29265342042, 70902216735, -102243223642, -101228903682, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v108 (x : Fin dimension → ℝ) : ℝ := v4 x*v32 x

theorem h108 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m108.Mem u ((D : ℝ)*v108 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h4 hu hx) (h32 hu hx) (by decide +kernel)

def m109 : Model dimension := ⟨-545929295783706465885085,![-101386178303, -31051928877, 58530684084, 111595926873, -83886880132, -107793596409, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],6⟩

def v109 (x : Fin dimension → ℝ) : ℝ := v107 x+v108 x

theorem h109 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m109.Mem u ((D : ℝ)*v109 x) := by simpa only [v109,mul_add,mul_neg] using (round_mem (b := m109) hu (add_mem (h107 hu hx) (h108 hu hx)) (by decide +kernel))

def m110 : Model dimension := ⟨-671362916837051325947005,![-101386178302, 31051928877, 0, 30208506597, -120599567152, -94664210954, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v110 (x : Fin dimension → ℝ) : ℝ := v96 x*v44 x

theorem h110 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m110.Mem u ((D : ℝ)*v110 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h96 hu hx) (h44 hu hx) (by decide +kernel)

def m111 : Model dimension := ⟨-1217292212620757791832090,![-202772356605, 0, 58530684084, 141804433470, -204486447284, -202457807363, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v111 (x : Fin dimension → ℝ) : ℝ := v109 x+v110 x

theorem h111 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m111.Mem u ((D : ℝ)*v111 x) := by simpa only [v111,mul_add,mul_neg] using (round_mem (b := m111) hu (add_mem (h109 hu hx) (h110 hu hx)) (by decide +kernel))

def m112 : Model dimension := ⟨160065652003546486270616,![0, 0, 0, 180956420692, 26888577920, -16754388700, -202623943118, 0, 44542820553, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v112 (x : Fin dimension → ℝ) : ℝ := -(v101 x)

theorem h112 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m112.Mem u ((D : ℝ)*v112 x) := by simpa only [v112,mul_add,mul_neg] using (round_mem (b := m112) hu (neg_mem (h101 hu hx)) (by decide +kernel))

def m113 : Model dimension := ⟨-168668825558045512912717,![-12811135403, -18284797620, -13534811238, -94777246238, -115707400355, 93935999440, 116157721310, -132799248815, -125269583302, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v113 (x : Fin dimension → ℝ) : ℝ := -(v106 x)

theorem h113 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m113.Mem u ((D : ℝ)*v113 x) := by simpa only [v113,mul_add,mul_neg] using (round_mem (b := m113) hu (neg_mem (h106 hu hx)) (by decide +kernel))

def m114 : Model dimension := ⟨171165747921223460423340,![24172387731, 0, 0, 193505231767, 28753224022, -17916257716, -216675335004, 0, 47631737972, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],13⟩

def v114 (x : Fin dimension → ℝ) : ℝ := v112 x*v0 x

theorem h114 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m114.Mem u ((D : ℝ)*v114 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h0 hu hx) (by decide +kernel)

def m115 : Model dimension := ⟨-34146331258794319470331,![-2593563285, -3701684377, -2740068572, -41343072373, -23424501881, 19016968568, 23515667563, -26884678458, -25360327695, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],6⟩

def v115 (x : Fin dimension → ℝ) : ℝ := v113 x*v3 x

theorem h115 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m115.Mem u ((D : ℝ)*v115 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h3 hu hx) (by decide +kernel)

def m116 : Model dimension := ⟨137019416662429140953009,![21578824446, -3701684377, -2740068572, 152162159394, 5328722141, 1100710852, -193159667441, -26884678458, 22271410277, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],19⟩

def v116 (x : Fin dimension → ℝ) : ℝ := v114 x+v115 x

theorem h116 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m116.Mem u ((D : ℝ)*v116 x) := by simpa only [v116,mul_add,mul_neg] using (round_mem (b := m116) hu (add_mem (h114 hu hx) (h115 hu hx)) (by decide +kernel))

def m117 : Model dimension := ⟨-107722795582739826402051,![-17944093369, 0, 5179601785, 12548811075, -18095779741, -17916257716, -183695391764, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v117 (x : Fin dimension → ℝ) : ℝ := v111 x*v6 x

theorem h117 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m117.Mem u ((D : ℝ)*v117 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h6 hu hx) (by decide +kernel)

def m118 : Model dimension := ⟨29296621079689314550958,![3634731077, -3701684377, 2439533213, 164710970469, -12767057600, -16815546864, -376855059205, -26884678458, 22271410277, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],22⟩

def v118 (x : Fin dimension → ℝ) : ℝ := v116 x+v117 x

theorem h118 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m118.Mem u ((D : ℝ)*v118 x) := by simpa only [v118,mul_add,mul_neg] using (round_mem (b := m118) hu (add_mem (h116 hu hx) (h117 hu hx)) (by decide +kernel))

def m119 : Model dimension := ⟨41017881943790129120185,![0, 27357466803, 0, 46371279584, 6890375924, -4293422912, -51923725507, 0, 11414392357, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5⟩

def v119 (x : Fin dimension → ℝ) : ℝ := v112 x*v1 x

theorem h119 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m119.Mem u ((D : ℝ)*v119 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h1 hu hx) (by decide +kernel)

def m120 : Model dimension := ⟨-126180007341767484313605,![-9583923727, -13678733401, -10125300723, -70902216735, -107756232056, 70272885696, 86896805496, -99346219641, -93713327809, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v120 (x : Fin dimension → ℝ) : ℝ := v113 x*v4 x

theorem h120 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m120.Mem u ((D : ℝ)*v120 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h4 hu hx) (by decide +kernel)

def m121 : Model dimension := ⟨-85162125397977355193420,![-9583923727, 13678733402, -10125300723, -24530937151, -100865856132, 65979462784, 34973079989, -99346219641, -82298935452, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],16⟩

def v121 (x : Fin dimension → ℝ) : ℝ := v119 x+v120 x

theorem h121 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m121.Mem u ((D : ℝ)*v121 x) := by simpa only [v121,mul_add,mul_neg] using (round_mem (b := m121) hu (add_mem (h119 hu hx) (h120 hu hx)) (by decide +kernel))

def m122 : Model dimension := ⟨819227101775069190242872,![136464037393, 0, -39390642764, -95433153885, 137617605554, 136252348481, 0, -198692439281, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v122 (x : Fin dimension → ℝ) : ℝ := v111 x*v7 x

theorem h122 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m122.Mem u ((D : ℝ)*v122 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h7 hu hx) (by decide +kernel)

def m123 : Model dimension := ⟨734064976377091835049452,![126880113666, 13678733402, -49515943487, -119964091036, 36751749422, 202231811265, 34973079989, -298038658922, -82298935452, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],25⟩

def v123 (x : Fin dimension → ℝ) : ℝ := v121 x+v122 x

theorem h123 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m123.Mem u ((D : ℝ)*v123 x) := by simpa only [v123,mul_add,mul_neg] using (round_mem (b := m123) hu (add_mem (h121 hu hx) (h122 hu hx)) (by decide +kernel))

def m124 : Model dimension := ⟨95532255082157451667028,![0, 0, 25585101464, 108000528058, 16047955651, -9999550278, -120932392287, 0, 26584567282, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v124 (x : Fin dimension → ℝ) : ℝ := v112 x*v2 x

theorem h124 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m124.Mem u ((D : ℝ)*v124 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h112 hu hx) (h2 hu hx) (by decide +kernel)

def m125 : Model dimension := ⟨-125209358209728015255385,![-9510198677, -13573508723, -10047411091, -70356796136, -85894054759, 52077406365, 86228345328, -98581991425, -92992431035, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v125 (x : Fin dimension → ℝ) : ℝ := v113 x*v5 x

theorem h125 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m125.Mem u ((D : ℝ)*v125 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h113 hu hx) (h5 hu hx) (by decide +kernel)

def m126 : Model dimension := ⟨-29677103127570563588357,![-9510198677, -13573508723, 15537690373, 37643731922, -69846099108, 42077856087, -34704046959, -98581991425, -66407863753, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],20⟩

def v126 (x : Fin dimension → ℝ) : ℝ := v124 x+v125 x

theorem h126 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m126.Mem u ((D : ℝ)*v126 x) := by simpa only [v126,mul_add,mul_neg] using (round_mem (b := m126) hu (add_mem (h124 hu hx) (h125 hu hx)) (by decide +kernel))

def m127 : Model dimension := ⟨-927109248613312562213601,![-154434674947, 0, 44577906586, 108000528058, -155740153866, -154195109206, 0, 0, -148073708496, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v127 (x : Fin dimension → ℝ) : ℝ := v111 x*v8 x

theorem h127 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m127.Mem u ((D : ℝ)*v127 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h111 hu hx) (h8 hu hx) (by decide +kernel)

def m128 : Model dimension := ⟨-956786351740883125801958,![-163944873624, -13573508723, 60115596959, 145644259980, -225586252974, -112117253119, -34704046959, -98581991425, -214481572249, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],30⟩

def v128 (x : Fin dimension → ℝ) : ℝ := v126 x+v127 x

theorem h128 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m128.Mem u ((D : ℝ)*v128 x) := by simpa only [v128,mul_add,mul_neg] using (round_mem (b := m128) hu (add_mem (h126 hu hx) (h127 hu hx)) (by decide +kernel))

def m129 : Model dimension := ⟨-29296621079689314550958,![-3634731077, 3701684377, -2439533213, -164710970469, 12767057600, 16815546864, 376855059205, 26884678458, -22271410277, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],22⟩

def v129 (x : Fin dimension → ℝ) : ℝ := -(v118 x)

theorem h129 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m129.Mem u ((D : ℝ)*v129 x) := by simpa only [v129,mul_add,mul_neg] using (round_mem (b := m129) hu (neg_mem (h118 hu hx)) (by decide +kernel))

def m130 : Model dimension := ⟨956786351740883125801958,![163944873624, 13573508723, -60115596959, -145644259980, 225586252974, 112117253119, 34704046959, 98581991425, 214481572249, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],30⟩

def v130 (x : Fin dimension → ℝ) : ℝ := -(v128 x)

theorem h130 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m130.Mem u ((D : ℝ)*v130 x) := by simpa only [v130,mul_add,mul_neg] using (round_mem (b := m130) hu (neg_mem (h128 hu hx)) (by decide +kernel))

def m131 : Model dimension := ⟨-31328258098486971139661,![-3886789299, 3958385619, -2608707876, -176133205958, 10848410083, 15917905342, 402988881495, 32298871432, -26481845819, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],26⟩

def v131 (x : Fin dimension → ℝ) : ℝ := v129 x*v12 x

theorem h131 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m131.Mem u ((D : ℝ)*v131 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h129 hu hx) (h12 hu hx) (by decide +kernel)

def m132 : Model dimension := ⟨-64960188338402709335572,![-11228101524, -1210482895, 4381853267, -62822309697, -3252301419, -11096746941, 79136917417, 26374569062, -10794075807, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],8⟩

def v132 (x : Fin dimension → ℝ) : ℝ := v123 x*v24 x

theorem h132 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m132.Mem u ((D : ℝ)*v132 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h123 hu hx) (h24 hu hx) (by decide +kernel)

def m133 : Model dimension := ⟨-96288446436889680475233,![-15114890823, 2747902724, 1773145391, -238955515655, 7596108664, 4821158401, 482125798912, 58673440494, -37275921626, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],34⟩

def v133 (x : Fin dimension → ℝ) : ℝ := v131 x+v132 x

theorem h133 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m133.Mem u ((D : ℝ)*v133 x) := by simpa only [v133,mul_add,mul_neg] using (round_mem (b := m133) hu (add_mem (h131 hu hx) (h132 hu hx)) (by decide +kernel))

def m134 : Model dimension := ⟨-193697582243462224446887,![-33189986024, -2747902724, 12170162926, -55096713355, -56309319965, -22697690887, -115038220504, 11658743672, -43420939173, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v134 (x : Fin dimension → ℝ) : ℝ := v130 x*v36 x

theorem h134 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m134.Mem u ((D : ℝ)*v134 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h130 hu hx) (h36 hu hx) (by decide +kernel)

def m135 : Model dimension := ⟨-289986028680351904922120,![-48304876847, 0, 13943308317, -294052229010, -48713211301, -17876532486, 367087578408, 70332184166, -80696860799, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],44⟩

def v135 (x : Fin dimension → ℝ) : ℝ := v133 x+v134 x

theorem h135 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m135.Mem u ((D : ℝ)*v135 x) := by simpa only [v135,mul_add,mul_neg] using (round_mem (b := m135) hu (add_mem (h133 hu hx) (h134 hu hx)) (by decide +kernel))

def m136 : Model dimension := ⟨17485152142248238831997,![2169322725, 1604284035, 4607481215, 98304728396, -7619784682, -10036051409, -224919045369, -18899641108, 14205504298, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],16⟩

def v136 (x : Fin dimension → ℝ) : ℝ := v129 x*v16 x

theorem h136 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m136.Mem u ((D : ℝ)*v136 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h129 hu hx) (h16 hu hx) (by decide +kernel)

def m137 : Model dimension := ⟨559075644801104776401468,![181062991527, 10417942475, -48095456517, -91366573406, 27990721076, 154022986957, -39477389389, -226991016837, 32805070756, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],23⟩

def v137 (x : Fin dimension → ℝ) : ℝ := v123 x*v28 x

theorem h137 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m137.Mem u ((D : ℝ)*v137 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h123 hu hx) (h28 hu hx) (by decide +kernel)

def m138 : Model dimension := ⟨576560796943353015233465,![183232314252, 12022226510, -43487975302, 6938154990, 20370936394, 143986935548, -264396434758, -245890657945, 47010575054, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],39⟩

def v138 (x : Fin dimension → ℝ) : ℝ := v136 x+v137 x

theorem h138 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m138.Mem u ((D : ℝ)*v138 x) := by simpa only [v138,mul_add,mul_neg] using (round_mem (b := m138) hu (add_mem (h136 hu hx) (h137 hu hx)) (by decide +kernel))

def m139 : Model dimension := ⟨710259318216902050461493,![218942786853, 24547368731, -44626120380, -108117337384, 167461354298, 83228950346, 62761446176, -93820222659, 159217922579, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],27⟩

def v139 (x : Fin dimension → ℝ) : ℝ := v130 x*v40 x

theorem h139 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m139.Mem u ((D : ℝ)*v139 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h130 hu hx) (h40 hu hx) (by decide +kernel)

def m140 : Model dimension := ⟨1286820115160255065694958,![402175101105, 36569595241, -88114095682, -101179182394, 187832290692, 227215885894, -201634988582, -339710880604, 206228497633, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],66⟩

def v140 (x : Fin dimension → ℝ) : ℝ := v138 x+v139 x

theorem h140 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m140.Mem u ((D : ℝ)*v140 x) := by simpa only [v140,mul_add,mul_neg] using (round_mem (b := m140) hu (add_mem (h138 hu hx) (h139 hu hx)) (by decide +kernel))

def m141 : Model dimension := ⟨7507452909210437870912,![931423877, -4665621109, 4128324941, 42208275523, -1074315255, -5094915056, -96571601308, -6889376661, 5707196179, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v141 (x : Fin dimension → ℝ) : ℝ := v129 x*v20 x

theorem h141 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m141.Mem u ((D : ℝ)*v141 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h129 hu hx) (h20 hu hx) (by decide +kernel)

def m142 : Model dimension := ⟨-494019362711016531995024,![-167681265074, -9205668947, 57077580390, 138283945895, -24733608621, -218264649066, -23536579518, 200577432628, 55386469798, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],21⟩

def v142 (x : Fin dimension → ℝ) : ℝ := v123 x*v32 x

theorem h142 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m142.Mem u ((D : ℝ)*v142 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h123 hu hx) (h32 hu hx) (by decide +kernel)

def m143 : Model dimension := ⟨-486511909801806094124112,![-166749841197, -13871290056, 61205905331, 180492221418, -25807923876, -223359564122, -120108180826, 193688055967, 61093665977, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],30⟩

def v143 (x : Fin dimension → ℝ) : ℝ := v141 x+v142 x

theorem h143 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m143.Mem u ((D : ℝ)*v143 x) := by simpa only [v143,mul_add,mul_neg] using (round_mem (b := m143) hu (add_mem (h141 hu hx) (h142 hu hx)) (by decide +kernel))

def m144 : Model dimension := ⟨715765397000530821816790,![230737690034, -22951385730, -44972071398, -141161916983, 297335309432, 83874158576, 25961862754, 73748520870, 160452213214, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],27⟩

def v144 (x : Fin dimension → ℝ) : ℝ := v130 x*v44 x

theorem h144 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m144.Mem u ((D : ℝ)*v144 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h130 hu hx) (h44 hu hx) (by decide +kernel)

def m145 : Model dimension := ⟨229253487198724727692678,![63987848837, -36822675786, 16233833933, 39330304435, 271527385556, -139485405546, -94146318072, 267436576837, 221545879191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],57⟩

def v145 (x : Fin dimension → ℝ) : ℝ := v143 x+v144 x

theorem h145 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m145.Mem u ((D : ℝ)*v145 x) := by simpa only [v145,mul_add,mul_neg] using (round_mem (b := m145) hu (add_mem (h143 hu hx) (h144 hu hx)) (by decide +kernel))

def m146 : Model dimension := ⟨289986028680351904922120,![48304876847, 0, -13943308317, 294052229010, 48713211301, 17876532486, -367087578408, -70332184166, 80696860799, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],44⟩

def v146 (x : Fin dimension → ℝ) : ℝ := -(v135 x)

theorem h146 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m146.Mem u ((D : ℝ)*v146 x) := by simpa only [v146,mul_add,mul_neg] using (round_mem (b := m146) hu (neg_mem (h135 hu hx)) (by decide +kernel))

def m147 : Model dimension := ⟨-1286820115160255065694958,![-402175101105, -36569595241, 88114095682, 101179182394, -187832290692, -227215885894, 201634988582, 339710880604, -206228497633, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],66⟩

def v147 (x : Fin dimension → ℝ) : ℝ := -(v140 x)

theorem h147 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m147.Mem u ((D : ℝ)*v147 x) := by simpa only [v147,mul_add,mul_neg] using (round_mem (b := m147) hu (neg_mem (h140 hu hx)) (by decide +kernel))

def m148 : Model dimension := ⟨-106982421797201745281024,![0, 0, 0, 0, 0, 0, -182432861843, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v148 (x : Fin dimension → ℝ) : ℝ := -(v6 x)

theorem h148 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m148.Mem u ((D : ℝ)*v148 x) := by simpa only [v148,mul_add,mul_neg] using (round_mem (b := m148) hu (neg_mem (h6 hu hx)) (by decide +kernel))

def m149 : Model dimension := ⟨-920737269680812729565184,![0, 0, 0, 0, 0, 0, 0, 0, -147056004755, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v149 (x : Fin dimension → ℝ) : ℝ := -(v8 x)

theorem h149 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m149.Mem u ((D : ℝ)*v149 x) := by simpa only [v149,mul_add,mul_neg] using (round_mem (b := m149) hu (neg_mem (h8 hu hx)) (by decide +kernel))

def m150 : Model dimension := ⟨-114401347273030896440662,![0, 0, 0, 0, -10239385832, -7536198539, -195084059896, 12962861809, -9735343104, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v150 (x : Fin dimension → ℝ) : ℝ := v148 x*v12 x

theorem h150 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m150.Mem u ((D : ℝ)*v150 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h148 hu hx) (h12 hu hx) (by decide +kernel)

def m151 : Model dimension := ⟨71998242033526603714978,![0, 0, 0, 81395002684, 0, -7536198539, -91141150621, -17462198580, 20035558753, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v151 (x : Fin dimension → ℝ) : ℝ := v7 x*v24 x

theorem h151 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m151.Mem u ((D : ℝ)*v151 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h7 hu hx) (h24 hu hx) (by decide +kernel)

def m152 : Model dimension := ⟨-42403105239504292725684,![0, 0, 0, 81395002684, -10239385832, -15072397078, -286225210517, -4499336771, 10300215649, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],6⟩

def v152 (x : Fin dimension → ℝ) : ℝ := v150 x+v151 x

theorem h152 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m152.Mem u ((D : ℝ)*v152 x) := by simpa only [v152,mul_add,mul_neg] using (round_mem (b := m152) hu (add_mem (h150 hu hx) (h151 hu hx)) (by decide +kernel))

def m153 : Model dimension := ⟨186399589306557500155639,![0, 0, 0, 81395002684, 10239385832, 0, 103942909276, -30425060389, 29770901857, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v153 (x : Fin dimension → ℝ) : ℝ := v149 x*v36 x

theorem h153 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m153.Mem u ((D : ℝ)*v153 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h149 hu hx) (h36 hu hx) (by decide +kernel)

def m154 : Model dimension := ⟨143996484067053207429955,![0, 0, 0, 162790005368, 0, -15072397078, -182282301241, -34924397160, 40071117506, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v154 (x : Fin dimension → ℝ) : ℝ := v152 x+v153 x

theorem h154 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m154.Mem u ((D : ℝ)*v154 x) := by simpa only [v154,mul_add,mul_neg] using (round_mem (b := m154) hu (add_mem (h152 hu hx) (h153 hu hx)) (by decide +kernel))

def m155 : Model dimension := ⟨63850500594660529329091,![0, 13925994767, 11508292407, 0, 0, 0, 108881714939, -10421993652, 3334806332, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v155 (x : Fin dimension → ℝ) : ℝ := v148 x*v16 x

theorem h155 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m155.Mem u ((D : ℝ)*v155 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h148 hu hx) (h16 hu hx) (by decide +kernel)

def m156 : Model dimension := ⟨-619648197134978464090526,![-93576456227, 0, 11508292407, 0, 0, 0, 73276449846, 150287278727, -105830523512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4⟩

def v156 (x : Fin dimension → ℝ) : ℝ := v7 x*v28 x

theorem h156 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m156.Mem u ((D : ℝ)*v156 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h7 hu hx) (h28 hu hx) (by decide +kernel)

def m157 : Model dimension := ⟨-555797696540317934761435,![-93576456227, 13925994767, 23016584814, 0, 0, 0, 182158164785, 139865285075, -102495717180, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],6⟩

def v157 (x : Fin dimension → ℝ) : ℝ := v155 x+v156 x

theorem h157 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m157.Mem u ((D : ℝ)*v157 x) := by simpa only [v157,mul_add,mul_neg] using (round_mem (b := m157) hu (add_mem (h155 hu hx) (h156 hu hx)) (by decide +kernel))

def m158 : Model dimension := ⟨-683498697729638993419617,![-93576456227, -13925994767, 0, 0, 0, 0, -35605265093, 160709272379, -109165329843, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3⟩

def v158 (x : Fin dimension → ℝ) : ℝ := v149 x*v40 x

theorem h158 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m158.Mem u ((D : ℝ)*v158 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h149 hu hx) (h40 hu hx) (by decide +kernel)

def m159 : Model dimension := ⟨-1239296394269956928181052,![-187152912454, 0, 23016584814, 0, 0, 0, 146552899692, 300574557454, -211661047023, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v159 (x : Fin dimension → ℝ) : ℝ := v157 x+v158 x

theorem h159 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m159.Mem u ((D : ℝ)*v159 x) := by simpa only [v159,mul_add,mul_neg] using (round_mem (b := m159) hu (add_mem (h157 hu hx) (h158 hu hx)) (by decide +kernel))

end ABCFlow.KAM.CoreIAffineScaled

