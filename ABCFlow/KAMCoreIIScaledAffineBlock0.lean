/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIAffineInit

import ABCFlow.RationalAffineScaled

set_option autoImplicit false

set_option maxRecDepth 65536

set_option maxHeartbeats 4000000

set_option linter.unusedVariables false

noncomputable section

namespace ABCFlow.KAM.CoreIIAffineScaled

open RationalAffineArithmetic CoreIIAffine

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

def m9 : Model dimension := scale D (seed 9)

def v9 (x : Fin dimension → ℝ) : ℝ := x 9

theorem h9 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m9.Mem u ((D : ℝ)*v9 x) := by exact scale_mem D (hx 9)

def m10 : Model dimension := scale D (seed 10)

def v10 (x : Fin dimension → ℝ) : ℝ := x 10

theorem h10 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m10.Mem u ((D : ℝ)*v10 x) := by exact scale_mem D (hx 10)

def m11 : Model dimension := scale D (seed 11)

def v11 (x : Fin dimension → ℝ) : ℝ := x 11

theorem h11 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m11.Mem u ((D : ℝ)*v11 x) := by exact scale_mem D (hx 11)

def m12 : Model dimension := scale D (seed 12)

def v12 (x : Fin dimension → ℝ) : ℝ := x 12

theorem h12 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m12.Mem u ((D : ℝ)*v12 x) := by exact scale_mem D (hx 12)

def m13 : Model dimension := scale D (seed 13)

def v13 (x : Fin dimension → ℝ) : ℝ := x 13

theorem h13 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m13.Mem u ((D : ℝ)*v13 x) := by exact scale_mem D (hx 13)

def m14 : Model dimension := scale D (seed 14)

def v14 (x : Fin dimension → ℝ) : ℝ := x 14

theorem h14 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m14.Mem u ((D : ℝ)*v14 x) := by exact scale_mem D (hx 14)

def m15 : Model dimension := scale D (seed 15)

def v15 (x : Fin dimension → ℝ) : ℝ := x 15

theorem h15 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m15.Mem u ((D : ℝ)*v15 x) := by exact scale_mem D (hx 15)

def m16 : Model dimension := scale D (seed 16)

def v16 (x : Fin dimension → ℝ) : ℝ := x 16

theorem h16 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m16.Mem u ((D : ℝ)*v16 x) := by exact scale_mem D (hx 16)

def m17 : Model dimension := scale D (seed 17)

def v17 (x : Fin dimension → ℝ) : ℝ := x 17

theorem h17 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m17.Mem u ((D : ℝ)*v17 x) := by exact scale_mem D (hx 17)

def m18 : Model dimension := scale D (seed 18)

def v18 (x : Fin dimension → ℝ) : ℝ := x 18

theorem h18 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m18.Mem u ((D : ℝ)*v18 x) := by exact scale_mem D (hx 18)

def m19 : Model dimension := scale D (seed 19)

def v19 (x : Fin dimension → ℝ) : ℝ := x 19

theorem h19 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m19.Mem u ((D : ℝ)*v19 x) := by exact scale_mem D (hx 19)

def m20 : Model dimension := scale D (seed 20)

def v20 (x : Fin dimension → ℝ) : ℝ := x 20

theorem h20 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m20.Mem u ((D : ℝ)*v20 x) := by exact scale_mem D (hx 20)

def m21 : Model dimension := scale D (seed 21)

def v21 (x : Fin dimension → ℝ) : ℝ := x 21

theorem h21 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m21.Mem u ((D : ℝ)*v21 x) := by exact scale_mem D (hx 21)

def m22 : Model dimension := ⟨11931619589859104168195094,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 37988, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v22 (x : Fin dimension → ℝ) : ℝ := v21 x*v21 x

theorem h22 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m22.Mem u ((D : ℝ)*v22 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h21 hu hx) (by decide +kernel)

def m23 : Model dimension := scale D (seed 22)

def v23 (x : Fin dimension → ℝ) : ℝ := x 22

theorem h23 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m23.Mem u ((D : ℝ)*v23 x) := by exact scale_mem D (hx 22)

def m24 : Model dimension := scale D (seed 23)

def v24 (x : Fin dimension → ℝ) : ℝ := x 23

theorem h24 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m24.Mem u ((D : ℝ)*v24 x) := by exact scale_mem D (hx 23)

def m25 : Model dimension := scale D (seed 24)

def v25 (x : Fin dimension → ℝ) : ℝ := x 24

theorem h25 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m25.Mem u ((D : ℝ)*v25 x) := by exact scale_mem D (hx 24)

def m26 : Model dimension := scale D (seed 25)

def v26 (x : Fin dimension → ℝ) : ℝ := x 25

theorem h26 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m26.Mem u ((D : ℝ)*v26 x) := by exact scale_mem D (hx 25)

def m27 : Model dimension := scale D (seed 26)

def v27 (x : Fin dimension → ℝ) : ℝ := x 26

theorem h27 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m27.Mem u ((D : ℝ)*v27 x) := by exact scale_mem D (hx 26)

def m28 : Model dimension := scale D (seed 27)

def v28 (x : Fin dimension → ℝ) : ℝ := x 27

theorem h28 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m28.Mem u ((D : ℝ)*v28 x) := by exact scale_mem D (hx 27)

def m29 : Model dimension := constant (0)

def v29 (x : Fin dimension → ℝ) : ℝ := (0 : ℝ)

theorem h29 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m29.Mem u ((D : ℝ)*v29 x) := by norm_num [m29,v29,Model.Mem,Model.eval,constant,linear,D]

def m30 : Model dimension := constant (-700212682582994633883648)

def v30 (x : Fin dimension → ℝ) : ℝ := ((-667774851401323923/1152921504606846976) : ℝ)

theorem h30 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m30.Mem u ((D : ℝ)*v30 x) := by norm_num [m30,v30,Model.Mem,Model.eval,constant,linear,D]

def m31 : Model dimension := ⟨-452855689742342336094643,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -73157232833817, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v31 (x : Fin dimension → ℝ) : ℝ := v23 x*v30 x

theorem h31 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m31.Mem u ((D : ℝ)*v31 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h23 hu hx) (h30 hu hx) (by decide +kernel)

def m32 : Model dimension := constant (-179771607319899209203712)

def v32 (x : Fin dimension → ℝ) : ℝ := ((-171443564720057687/1152921504606846976) : ℝ)

theorem h32 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m32.Mem u ((D : ℝ)*v32 x) := by norm_num [m32,v32,Model.Mem,Model.eval,constant,linear,D]

def m33 : Model dimension := ⟨63506082210257882411434,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -18782283812822, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v33 (x : Fin dimension → ℝ) : ℝ := v24 x*v32 x

theorem h33 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m33.Mem u ((D : ℝ)*v33 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h24 hu hx) (h32 hu hx) (by decide +kernel)

def m34 : Model dimension := ⟨-389349607532084453683209,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -73157232833817, -18782283812822, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v34 (x : Fin dimension → ℝ) : ℝ := v31 x+v33 x

theorem h34 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m34.Mem u ((D : ℝ)*v34 x) := by simpa only [v34,mul_add,mul_neg] using (round_mem (b := m34) hu (add_mem (h31 hu hx) (h33 hu hx)) (by decide +kernel))

def m35 : Model dimension := constant (-1208925819614629174706176)

def v35 (x : Fin dimension → ℝ) : ℝ := (-1 : ℝ)

theorem h35 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m35.Mem u ((D : ℝ)*v35 x) := by norm_num [m35,v35,Model.Mem,Model.eval,constant,linear,D]

def m36 : Model dimension := ⟨781860925268258284151191,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -126306863420569, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v36 (x : Fin dimension → ℝ) : ℝ := v25 x*v35 x

theorem h36 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m36.Mem u ((D : ℝ)*v36 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h25 hu hx) (h35 hu hx) (by decide +kernel)

def m37 : Model dimension := ⟨392511317736173830467982,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -73157232833817, -18782283812822, -126306863420569, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v37 (x : Fin dimension → ℝ) : ℝ := v34 x+v36 x

theorem h37 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m37.Mem u ((D : ℝ)*v37 x) := by simpa only [v37,mul_add,mul_neg] using (round_mem (b := m37) hu (add_mem (h34 hu hx) (h36 hu hx)) (by decide +kernel))

def m38 : Model dimension := constant (510405533178443810734080)

def v38 (x : Fin dimension → ℝ) : ℝ := ((486760647943919955/1152921504606846976) : ℝ)

theorem h38 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m38.Mem u ((D : ℝ)*v38 x) := by norm_num [m38,v38,Model.Mem,Model.eval,constant,linear,D]

def m39 : Model dimension := ⟨330099776146850435898386,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 53326449747614, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v39 (x : Fin dimension → ℝ) : ℝ := v23 x*v38 x

theorem h39 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m39.Mem u ((D : ℝ)*v39 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h23 hu hx) (h38 hu hx) (by decide +kernel)

def m40 : Model dimension := ⟨427064894346370890554985,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -126306863420569, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v40 (x : Fin dimension → ℝ) : ℝ := v24 x*v35 x

theorem h40 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m40.Mem u ((D : ℝ)*v40 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h24 hu hx) (h35 hu hx) (by decide +kernel)

def m41 : Model dimension := ⟨757164670493221326453371,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 53326449747614, -126306863420569, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v41 (x : Fin dimension → ℝ) : ℝ := v39 x+v40 x

theorem h41 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m41.Mem u ((D : ℝ)*v41 x) := by simpa only [v41,mul_add,mul_neg] using (round_mem (b := m41) hu (add_mem (h39 hu hx) (h40 hu hx)) (by decide +kernel))

def m42 : Model dimension := constant (-115856479857532615000064)

def v42 (x : Fin dimension → ℝ) : ℝ := ((-110489349229366889/1152921504606846976) : ℝ)

theorem h42 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m42.Mem u ((D : ℝ)*v42 x) := by norm_num [m42,v42,Model.Mem,Model.eval,constant,linear,D]

def m43 : Model dimension := ⟨74929042849468833544620,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -12104521501921, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v43 (x : Fin dimension → ℝ) : ℝ := v25 x*v42 x

theorem h43 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m43.Mem u ((D : ℝ)*v43 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h25 hu hx) (h42 hu hx) (by decide +kernel)

def m44 : Model dimension := ⟨832093713342690159997991,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 53326449747614, -126306863420569, -12104521501921, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v44 (x : Fin dimension → ℝ) : ℝ := v41 x+v43 x

theorem h44 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m44.Mem u ((D : ℝ)*v44 x) := by simpa only [v44,mul_add,mul_neg] using (round_mem (b := m44) hu (add_mem (h41 hu hx) (h43 hu hx)) (by decide +kernel))

def m45 : Model dimension := ⟨-781860925268258284151191,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -126306863420569, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v45 (x : Fin dimension → ℝ) : ℝ := v23 x*v35 x

theorem h45 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m45.Mem u ((D : ℝ)*v45 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h23 hu hx) (h35 hu hx) (by decide +kernel)

def m46 : Model dimension := constant (-585858892486183555694592)

def v46 (x : Fin dimension → ℝ) : ℝ := ((-558718578802283817/1152921504606846976) : ℝ)

theorem h46 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m46.Mem u ((D : ℝ)*v46 x) := by norm_num [m46,v46,Model.Mem,Model.eval,constant,linear,D]

def m47 : Model dimension := ⟨206960395718283477069207,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -61209710237280, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v47 (x : Fin dimension → ℝ) : ℝ := v24 x*v46 x

theorem h47 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m47.Mem u ((D : ℝ)*v47 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h24 hu hx) (h46 hu hx) (by decide +kernel)

def m48 : Model dimension := ⟨-574900529549974807081984,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -126306863420569, -61209710237280, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v48 (x : Fin dimension → ℝ) : ℝ := v45 x+v47 x

theorem h48 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m48.Mem u ((D : ℝ)*v48 x) := by simpa only [v48,mul_add,mul_neg] using (round_mem (b := m48) hu (add_mem (h45 hu hx) (h47 hu hx)) (by decide +kernel))

def m49 : Model dimension := constant (787332002111194043252736)

def v49 (x : Fin dimension → ℝ) : ℝ := ((750858308898157161/1152921504606846976) : ℝ)

theorem h49 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m49.Mem u ((D : ℝ)*v49 x) := by norm_num [m49,v49,Model.Mem,Model.eval,constant,linear,D]

def m50 : Model dimension := ⟨-509199255799002619451049,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 82259336382610, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v50 (x : Fin dimension → ℝ) : ℝ := v25 x*v49 x

theorem h50 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m50.Mem u ((D : ℝ)*v50 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h25 hu hx) (h49 hu hx) (by decide +kernel)

def m51 : Model dimension := ⟨-1084099785348977426533033,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -126306863420569, -61209710237280, 82259336382610, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v51 (x : Fin dimension → ℝ) : ℝ := v48 x+v50 x

theorem h51 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m51.Mem u ((D : ℝ)*v51 x) := by simpa only [v51,mul_add,mul_neg] using (round_mem (b := m51) hu (add_mem (h48 hu hx) (h50 hu hx)) (by decide +kernel))

def m52 : Model dimension := ⟨-473075495492445924509249,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -66303130091878, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v52 (x : Fin dimension → ℝ) : ℝ := v26 x*v30 x

theorem h52 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m52.Mem u ((D : ℝ)*v52 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h26 hu hx) (h30 hu hx) (by decide +kernel)

def m53 : Model dimension := ⟨-121456729253478610528049,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -17022571232198, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v53 (x : Fin dimension → ℝ) : ℝ := v27 x*v32 x

theorem h53 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m53.Mem u ((D : ℝ)*v53 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h27 hu hx) (h32 hu hx) (by decide +kernel)

def m54 : Model dimension := ⟨-594532224745924535037298,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -66303130091878, -17022571232198, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v54 (x : Fin dimension → ℝ) : ℝ := v52 x+v53 x

theorem h54 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m54.Mem u ((D : ℝ)*v54 x) := by simpa only [v54,mul_add,mul_neg] using (round_mem (b := m54) hu (add_mem (h52 hu hx) (h53 hu hx)) (by decide +kernel))

def m55 : Model dimension := ⟨-392155150711450009087062,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -114473170628181, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v55 (x : Fin dimension → ℝ) : ℝ := v28 x*v35 x

theorem h55 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m55.Mem u ((D : ℝ)*v55 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h28 hu hx) (h35 hu hx) (by decide +kernel)

def m56 : Model dimension := ⟨-986687375457374544124360,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -66303130091878, -17022571232198, -114473170628181, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v56 (x : Fin dimension → ℝ) : ℝ := v54 x+v55 x

theorem h56 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m56.Mem u ((D : ℝ)*v56 x) := by simpa only [v56,mul_add,mul_neg] using (round_mem (b := m56) hu (add_mem (h54 hu hx) (h55 hu hx)) (by decide +kernel))

def m57 : Model dimension := ⟨344838584785071500986722,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 48330293506122, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v57 (x : Fin dimension → ℝ) : ℝ := v26 x*v38 x

theorem h57 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m57.Mem u ((D : ℝ)*v57 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h26 hu hx) (h38 hu hx) (by decide +kernel)

def m58 : Model dimension := ⟨-816770668903179165619114,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -114473170628181, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v58 (x : Fin dimension → ℝ) : ℝ := v27 x*v35 x

theorem h58 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m58.Mem u ((D : ℝ)*v58 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h27 hu hx) (h35 hu hx) (by decide +kernel)

def m59 : Model dimension := ⟨-471932084118107664632392,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 48330293506122, -114473170628181, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v59 (x : Fin dimension → ℝ) : ℝ := v57 x+v58 x

theorem h59 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m59.Mem u ((D : ℝ)*v59 x) := by simpa only [v59,mul_add,mul_neg] using (round_mem (b := m59) hu (add_mem (h57 hu hx) (h58 hu hx)) (by decide +kernel))

def m60 : Model dimension := ⟨-37581888468484971466553,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -10970448618046, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v60 (x : Fin dimension → ℝ) : ℝ := v28 x*v42 x

theorem h60 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m60.Mem u ((D : ℝ)*v60 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h28 hu hx) (h42 hu hx) (by decide +kernel)

def m61 : Model dimension := ⟨-509513972586592636098945,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 48330293506122, -114473170628181, -10970448618046, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v61 (x : Fin dimension → ℝ) : ℝ := v59 x+v60 x

theorem h61 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m61.Mem u ((D : ℝ)*v61 x) := by simpa only [v61,mul_add,mul_neg] using (round_mem (b := m61) hu (add_mem (h59 hu hx) (h60 hu hx)) (by decide +kernel))

def m62 : Model dimension := ⟨-816770668903179165619114,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -114473170628181, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v62 (x : Fin dimension → ℝ) : ℝ := v26 x*v35 x

theorem h62 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m62.Mem u ((D : ℝ)*v62 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h26 hu hx) (h35 hu hx) (by decide +kernel)

def m63 : Model dimension := ⟨-395816146644425101565355,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -55474971148343, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v63 (x : Fin dimension → ℝ) : ℝ := v27 x*v46 x

theorem h63 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m63.Mem u ((D : ℝ)*v63 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h27 hu hx) (h46 hu hx) (by decide +kernel)

def m64 : Model dimension := ⟨-1212586815547604267184469,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -114473170628181, -55474971148343, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v64 (x : Fin dimension → ℝ) : ℝ := v62 x+v63 x

theorem h64 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m64.Mem u ((D : ℝ)*v64 x) := by simpa only [v64,mul_add,mul_neg] using (round_mem (b := m64) hu (add_mem (h62 hu hx) (h63 hu hx)) (by decide +kernel))

def m65 : Model dimension := ⟨255397225320479643876688,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 74552457360397, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v65 (x : Fin dimension → ℝ) : ℝ := v28 x*v49 x

theorem h65 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m65.Mem u ((D : ℝ)*v65 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h28 hu hx) (h49 hu hx) (by decide +kernel)

def m66 : Model dimension := ⟨-957189590227124623307781,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -114473170628181, -55474971148343, 74552457360397, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v66 (x : Fin dimension → ℝ) : ℝ := v64 x+v65 x

theorem h66 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m66.Mem u ((D : ℝ)*v66 x) := by simpa only [v66,mul_add,mul_neg] using (round_mem (b := m66) hu (add_mem (h64 hu hx) (h65 hu hx)) (by decide +kernel))

def m67 : Model dimension := scale D (seed 28)

def v67 (x : Fin dimension → ℝ) : ℝ := x 28

theorem h67 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m67.Mem u ((D : ℝ)*v67 x) := by exact scale_mem D (hx 28)

def m68 : Model dimension := scale D (seed 29)

def v68 (x : Fin dimension → ℝ) : ℝ := x 29

theorem h68 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m68.Mem u ((D : ℝ)*v68 x) := by exact scale_mem D (hx 29)

def m69 : Model dimension := scale D (seed 30)

def v69 (x : Fin dimension → ℝ) : ℝ := x 30

theorem h69 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m69.Mem u ((D : ℝ)*v69 x) := by exact scale_mem D (hx 30)

def m70 : Model dimension := scale D (seed 31)

def v70 (x : Fin dimension → ℝ) : ℝ := x 31

theorem h70 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m70.Mem u ((D : ℝ)*v70 x) := by exact scale_mem D (hx 31)

def m71 : Model dimension := scale D (seed 32)

def v71 (x : Fin dimension → ℝ) : ℝ := x 32

theorem h71 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m71.Mem u ((D : ℝ)*v71 x) := by exact scale_mem D (hx 32)

def m72 : Model dimension := scale D (seed 33)

def v72 (x : Fin dimension → ℝ) : ℝ := x 33

theorem h72 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m72.Mem u ((D : ℝ)*v72 x) := by exact scale_mem D (hx 33)

def m73 : Model dimension := scale D (seed 34)

def v73 (x : Fin dimension → ℝ) : ℝ := x 34

theorem h73 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m73.Mem u ((D : ℝ)*v73 x) := by exact scale_mem D (hx 34)

def m74 : Model dimension := scale D (seed 35)

def v74 (x : Fin dimension → ℝ) : ℝ := x 35

theorem h74 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m74.Mem u ((D : ℝ)*v74 x) := by exact scale_mem D (hx 35)

def m75 : Model dimension := scale D (seed 36)

def v75 (x : Fin dimension → ℝ) : ℝ := x 36

theorem h75 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m75.Mem u ((D : ℝ)*v75 x) := by exact scale_mem D (hx 36)

def m76 : Model dimension := scale D (seed 37)

def v76 (x : Fin dimension → ℝ) : ℝ := x 37

theorem h76 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m76.Mem u ((D : ℝ)*v76 x) := by exact scale_mem D (hx 37)

def m77 : Model dimension := scale D (seed 38)

def v77 (x : Fin dimension → ℝ) : ℝ := x 38

theorem h77 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m77.Mem u ((D : ℝ)*v77 x) := by exact scale_mem D (hx 38)

def m78 : Model dimension := scale D (seed 39)

def v78 (x : Fin dimension → ℝ) : ℝ := x 39

theorem h78 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m78.Mem u ((D : ℝ)*v78 x) := by exact scale_mem D (hx 39)

def m79 : Model dimension := scale D (seed 40)

def v79 (x : Fin dimension → ℝ) : ℝ := x 40

theorem h79 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m79.Mem u ((D : ℝ)*v79 x) := by exact scale_mem D (hx 40)

def m80 : Model dimension := scale D (seed 41)

def v80 (x : Fin dimension → ℝ) : ℝ := x 41

theorem h80 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m80.Mem u ((D : ℝ)*v80 x) := by exact scale_mem D (hx 41)

def m81 : Model dimension := scale D (seed 42)

def v81 (x : Fin dimension → ℝ) : ℝ := x 42

theorem h81 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m81.Mem u ((D : ℝ)*v81 x) := by exact scale_mem D (hx 42)

def m82 : Model dimension := scale D (seed 43)

def v82 (x : Fin dimension → ℝ) : ℝ := x 43

theorem h82 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m82.Mem u ((D : ℝ)*v82 x) := by exact scale_mem D (hx 43)

def m83 : Model dimension := ⟨-474756551878488815383513626,![-1034646527003566400734, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v83 (x : Fin dimension → ℝ) : ℝ := v30 x*v0 x

theorem h83 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m83.Mem u ((D : ℝ)*v83 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h30 hu hx) (h0 hu hx) (by decide +kernel)

def m84 : Model dimension := ⟨-374632089456723612273038729,![0, 444713105364945131231, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v84 (x : Fin dimension → ℝ) : ℝ := v38 x*v1 x

theorem h84 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m84.Mem u ((D : ℝ)*v84 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h38 hu hx) (h1 hu hx) (by decide +kernel)

def m85 : Model dimension := ⟨-849388641335212427656552355,![-1034646527003566400734, 444713105364945131231, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v85 (x : Fin dimension → ℝ) : ℝ := v83 x+v84 x

theorem h85 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m85.Mem u ((D : ℝ)*v85 x) := by simpa only [v85,mul_add,mul_neg] using (round_mem (b := m85) hu (add_mem (h83 hu hx) (h84 hu hx)) (by decide +kernel))

def m86 : Model dimension := ⟨366018529255746912736247808,![0, 0, -330595675194867580928, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v86 (x : Fin dimension → ℝ) : ℝ := v35 x*v2 x

theorem h86 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m86.Mem u ((D : ℝ)*v86 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h35 hu hx) (h2 hu hx) (by decide +kernel)

def m87 : Model dimension := ⟨-483370112079465514920304547,![-1034646527003566400734, 444713105364945131231, -330595675194867580928, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v87 (x : Fin dimension → ℝ) : ℝ := v85 x+v86 x

theorem h87 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m87.Mem u ((D : ℝ)*v87 x) := by simpa only [v87,mul_add,mul_neg] using (round_mem (b := m87) hu (add_mem (h85 hu hx) (h86 hu hx)) (by decide +kernel))

def m88 : Model dimension := ⟨-121888321276918562502843399,![-265633676444208738909, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v88 (x : Fin dimension → ℝ) : ℝ := v32 x*v0 x

theorem h88 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m88.Mem u ((D : ℝ)*v88 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h32 hu hx) (h0 hu hx) (by decide +kernel)

def m89 : Model dimension := ⟨887338354229930796314001408,![0, -1053329402698154377216, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v89 (x : Fin dimension → ℝ) : ℝ := v35 x*v1 x

theorem h89 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m89.Mem u ((D : ℝ)*v89 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h35 hu hx) (h1 hu hx) (by decide +kernel)

def m90 : Model dimension := ⟨765450032953012233811158009,![-265633676444208738909, -1053329402698154377216, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v90 (x : Fin dimension → ℝ) : ℝ := v88 x+v89 x

theorem h90 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m90.Mem u ((D : ℝ)*v90 x) := by simpa only [v90,mul_add,mul_neg] using (round_mem (b := m90) hu (add_mem (h88 hu hx) (h89 hu hx)) (by decide +kernel))

def m91 : Model dimension := ⟨177376648508962647812000890,![0, 0, -160210339615484080496, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v91 (x : Fin dimension → ℝ) : ℝ := v46 x*v2 x

theorem h91 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m91.Mem u ((D : ℝ)*v91 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h46 hu hx) (h2 hu hx) (by decide +kernel)

def m92 : Model dimension := ⟨942826681461974881623158899,![-265633676444208738909, -1053329402698154377216, -160210339615484080496, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v92 (x : Fin dimension → ℝ) : ℝ := v90 x+v91 x

theorem h92 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m92.Mem u ((D : ℝ)*v92 x) := by simpa only [v92,mul_add,mul_neg] using (round_mem (b := m92) hu (add_mem (h90 hu hx) (h91 hu hx)) (by decide +kernel))

def m93 : Model dimension := ⟨-819673033455929790262411264,![-1786329970567135887360, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v93 (x : Fin dimension → ℝ) : ℝ := v35 x*v0 x

theorem h93 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m93.Mem u ((D : ℝ)*v93 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h35 hu hx) (h0 hu hx) (by decide +kernel)

def m94 : Model dimension := ⟨85037391455852144421423439,![0, -100945016432808794990, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v94 (x : Fin dimension → ℝ) : ℝ := v42 x*v1 x

theorem h94 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m94.Mem u ((D : ℝ)*v94 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h42 hu hx) (h1 hu hx) (by decide +kernel)

def m95 : Model dimension := ⟨-734635642000077645840987825,![-1786329970567135887360, -100945016432808794990, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v95 (x : Fin dimension → ℝ) : ℝ := v93 x+v94 x

theorem h95 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m95.Mem u ((D : ℝ)*v95 x) := by simpa only [v95,mul_add,mul_neg] using (round_mem (b := m95) hu (add_mem (h93 hu hx) (h94 hu hx)) (by decide +kernel))

def m96 : Model dimension := ⟨-238375338480722305942085198,![0, 0, 215305646233488186234, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v96 (x : Fin dimension → ℝ) : ℝ := v49 x*v2 x

theorem h96 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m96.Mem u ((D : ℝ)*v96 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h49 hu hx) (h2 hu hx) (by decide +kernel)

def m97 : Model dimension := ⟨-973010980480799951783073023,![-1786329970567135887360, -100945016432808794990, 215305646233488186234, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v97 (x : Fin dimension → ℝ) : ℝ := v95 x+v96 x

theorem h97 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m97.Mem u ((D : ℝ)*v97 x) := by simpa only [v97,mul_add,mul_neg] using (round_mem (b := m97) hu (add_mem (h95 hu hx) (h96 hu hx)) (by decide +kernel))

def m98 : Model dimension := scale D (seed 44)

def v98 (x : Fin dimension → ℝ) : ℝ := x 44

theorem h98 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m98.Mem u ((D : ℝ)*v98 x) := by exact scale_mem D (hx 44)

def m99 : Model dimension := ⟨-483370112079465514920304547,![-1034646527003566400734, 444713105364945131231, -330595675194867580928, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 81720729432016864, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v99 (x : Fin dimension → ℝ) : ℝ := v87 x+v98 x

theorem h99 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m99.Mem u ((D : ℝ)*v99 x) := by simpa only [v99,mul_add,mul_neg] using (round_mem (b := m99) hu (add_mem (h87 hu hx) (h98 hu hx)) (by decide +kernel))

def m100 : Model dimension := scale D (seed 45)

def v100 (x : Fin dimension → ℝ) : ℝ := x 45

theorem h100 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m100.Mem u ((D : ℝ)*v100 x) := by exact scale_mem D (hx 45)

def m101 : Model dimension := ⟨942826681461974881623158899,![-265633676444208738909, -1053329402698154377216, -160210339615484080496, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 81720729432016864, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v101 (x : Fin dimension → ℝ) : ℝ := v92 x+v100 x

theorem h101 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m101.Mem u ((D : ℝ)*v101 x) := by simpa only [v101,mul_add,mul_neg] using (round_mem (b := m101) hu (add_mem (h92 hu hx) (h100 hu hx)) (by decide +kernel))

def m102 : Model dimension := scale D (seed 46)

def v102 (x : Fin dimension → ℝ) : ℝ := x 46

theorem h102 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m102.Mem u ((D : ℝ)*v102 x) := by exact scale_mem D (hx 46)

def m103 : Model dimension := ⟨-973010980480799951783073023,![-1786329970567135887360, -100945016432808794990, 215305646233488186234, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 81720729432016864, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v103 (x : Fin dimension → ℝ) : ℝ := v97 x+v102 x

theorem h103 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m103.Mem u ((D : ℝ)*v103 x) := by simpa only [v103,mul_add,mul_neg] using (round_mem (b := m103) hu (add_mem (h97 hu hx) (h102 hu hx)) (by decide +kernel))

def m104 : Model dimension := ⟨-1518551993073723837621028821,![-3250437928296597835172, 1397107424769615290624, -1038596944500753429447, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2417399, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 256733243229623377, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],17⟩

def v104 (x : Fin dimension → ℝ) : ℝ := v21 x*v99 x

theorem h104 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m104.Mem u ((D : ℝ)*v104 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h99 hu hx) (by decide +kernel)

def m105 : Model dimension := ⟨2961977376089384388748528237,![-834512806463174284830, -3309131913326646727709, -503315625965130607362, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4715203, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 256733243229623377, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],16⟩

def v105 (x : Fin dimension → ℝ) : ℝ := v21 x*v101 x

theorem h105 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m105.Mem u ((D : ℝ)*v105 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h101 hu hx) (by decide +kernel)

def m106 : Model dimension := ⟨-3056804148140682833324232756,![-5611921112420985685291, -317128122041813066643, 676402636483529422787, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4866158, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 256733243229623377, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],19⟩

def v106 (x : Fin dimension → ℝ) : ℝ := v21 x*v103 x

theorem h106 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m106.Mem u ((D : ℝ)*v106 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h103 hu hx) (by decide +kernel)

def m107 : Model dimension := ⟨-124933408390340108714853937,![0, 0, 0, -289035094030985459138, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v107 (x : Fin dimension → ℝ) : ℝ := v30 x*v3 x

theorem h107 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m107.Mem u ((D : ℝ)*v107 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h30 hu hx) (h3 hu hx) (by decide +kernel)

def m108 : Model dimension := ⟨-95336438551181169086601361,![0, 0, 0, 0, 122982812819838633448, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v108 (x : Fin dimension → ℝ) : ℝ := v38 x*v4 x

theorem h108 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m108.Mem u ((D : ℝ)*v108 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h38 hu hx) (h4 hu hx) (by decide +kernel)

def m109 : Model dimension := ⟨-220269846941521277801455298,![0, 0, 0, -289035094030985459138, 122982812819838633448, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v109 (x : Fin dimension → ℝ) : ℝ := v107 x+v108 x

theorem h109 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m109.Mem u ((D : ℝ)*v109 x) := by simpa only [v109,mul_add,mul_neg] using (round_mem (b := m109) hu (add_mem (h107 hu hx) (h108 hu hx)) (by decide +kernel))

def m110 : Model dimension := ⟨99245611287199884469338112,![0, 0, 0, 0, 0, -91160476188113108992, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v110 (x : Fin dimension → ℝ) : ℝ := v35 x*v5 x

theorem h110 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m110.Mem u ((D : ℝ)*v110 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h35 hu hx) (h5 hu hx) (by decide +kernel)

def m111 : Model dimension := ⟨-121024235654321393332117186,![0, 0, 0, -289035094030985459138, 122982812819838633448, -91160476188113108992, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v111 (x : Fin dimension → ℝ) : ℝ := v109 x+v110 x

theorem h111 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m111.Mem u ((D : ℝ)*v111 x) := by simpa only [v111,mul_add,mul_neg] using (round_mem (b := m111) hu (add_mem (h109 hu hx) (h110 hu hx)) (by decide +kernel))

def m112 : Model dimension := ⟨-32075225417846886223927418,![0, 0, 0, -74206458577890331105, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v112 (x : Fin dimension → ℝ) : ℝ := v32 x*v3 x

theorem h112 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m112.Mem u ((D : ℝ)*v112 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h32 hu hx) (h3 hu hx) (by decide +kernel)

def m113 : Model dimension := ⟨225810016981794797411368960,![0, 0, 0, 0, -291292096425523412992, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v113 (x : Fin dimension → ℝ) : ℝ := v35 x*v4 x

theorem h113 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m113.Mem u ((D : ℝ)*v113 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h35 hu hx) (h4 hu hx) (by decide +kernel)

def m114 : Model dimension := ⟨193734791563947911187441542,![0, 0, 0, -74206458577890331105, -291292096425523412992, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v114 (x : Fin dimension → ℝ) : ℝ := v112 x+v113 x

theorem h114 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m114.Mem u ((D : ℝ)*v114 x) := by simpa only [v114,mul_add,mul_neg] using (round_mem (b := m114) hu (add_mem (h112 hu hx) (h113 hu hx)) (by decide +kernel))

def m115 : Model dimension := ⟨48095526598454001965658977,![0, 0, 0, 0, 0, -44177380242491410714, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v115 (x : Fin dimension → ℝ) : ℝ := v46 x*v5 x

theorem h115 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m115.Mem u ((D : ℝ)*v115 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h46 hu hx) (h5 hu hx) (by decide +kernel)

def m116 : Model dimension := ⟨241830318162401913153100519,![0, 0, 0, -74206458577890331105, -291292096425523412992, -44177380242491410714, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v116 (x : Fin dimension → ℝ) : ℝ := v114 x+v115 x

theorem h116 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m116.Mem u ((D : ℝ)*v116 x) := by simpa only [v116,mul_add,mul_neg] using (round_mem (b := m116) hu (add_mem (h114 hu hx) (h115 hu hx)) (by decide +kernel))

def m117 : Model dimension := ⟨-215699068143683958650961920,![0, 0, 0, -499022649318243827712, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v117 (x : Fin dimension → ℝ) : ℝ := v35 x*v3 x

theorem h117 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m117.Mem u ((D : ℝ)*v117 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h35 hu hx) (h3 hu hx) (by decide +kernel)

def m118 : Model dimension := ⟨21640330001736548663181656,![0, 0, 0, 0, -27915754924433675386, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v118 (x : Fin dimension → ℝ) : ℝ := v42 x*v4 x

theorem h118 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m118.Mem u ((D : ℝ)*v118 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h42 hu hx) (h4 hu hx) (by decide +kernel)

def m119 : Model dimension := ⟨-194058738141947409987780264,![0, 0, 0, -499022649318243827712, -27915754924433675386, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v119 (x : Fin dimension → ℝ) : ℝ := v117 x+v118 x

theorem h119 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m119.Mem u ((D : ℝ)*v119 x) := by simpa only [v119,mul_add,mul_neg] using (round_mem (b := m119) hu (add_mem (h117 hu hx) (h118 hu hx)) (by decide +kernel))

def m120 : Model dimension := ⟨-64635269234640839961187911,![0, 0, 0, 0, 0, 59369697516656790378, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v120 (x : Fin dimension → ℝ) : ℝ := v49 x*v5 x

theorem h120 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m120.Mem u ((D : ℝ)*v120 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h49 hu hx) (h5 hu hx) (by decide +kernel)

def m121 : Model dimension := ⟨-258694007376588249948968175,![0, 0, 0, -499022649318243827712, -27915754924433675386, 59369697516656790378, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v121 (x : Fin dimension → ℝ) : ℝ := v119 x+v120 x

theorem h121 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m121.Mem u ((D : ℝ)*v121 x) := by simpa only [v121,mul_add,mul_neg] using (round_mem (b := m121) hu (add_mem (h119 hu hx) (h120 hu hx)) (by decide +kernel))

def m122 : Model dimension := scale D (seed 47)

def v122 (x : Fin dimension → ℝ) : ℝ := x 47

theorem h122 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m122.Mem u ((D : ℝ)*v122 x) := by exact scale_mem D (hx 47)

def m123 : Model dimension := ⟨-121024235654321393332117186,![0, 0, 0, -289035094030985459138, 122982812819838633448, -91160476188113108992, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 21548552280694897, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v123 (x : Fin dimension → ℝ) : ℝ := v111 x+v122 x

theorem h123 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m123.Mem u ((D : ℝ)*v123 x) := by simpa only [v123,mul_add,mul_neg] using (round_mem (b := m123) hu (add_mem (h111 hu hx) (h122 hu hx)) (by decide +kernel))

def m124 : Model dimension := scale D (seed 48)

def v124 (x : Fin dimension → ℝ) : ℝ := x 48

theorem h124 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m124.Mem u ((D : ℝ)*v124 x) := by exact scale_mem D (hx 48)

def m125 : Model dimension := ⟨241830318162401913153100519,![0, 0, 0, -74206458577890331105, -291292096425523412992, -44177380242491410714, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 21548552280694897, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v125 (x : Fin dimension → ℝ) : ℝ := v116 x+v124 x

theorem h125 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m125.Mem u ((D : ℝ)*v125 x) := by simpa only [v125,mul_add,mul_neg] using (round_mem (b := m125) hu (add_mem (h116 hu hx) (h124 hu hx)) (by decide +kernel))

def m126 : Model dimension := scale D (seed 49)

def v126 (x : Fin dimension → ℝ) : ℝ := x 49

theorem h126 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m126.Mem u ((D : ℝ)*v126 x) := by exact scale_mem D (hx 49)

def m127 : Model dimension := ⟨-258694007376588249948968175,![0, 0, 0, -499022649318243827712, -27915754924433675386, 59369697516656790378, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 21548552280694897, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v127 (x : Fin dimension → ℝ) : ℝ := v121 x+v126 x

theorem h127 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m127.Mem u ((D : ℝ)*v127 x) := by simpa only [v127,mul_add,mul_neg] using (round_mem (b := m127) hu (add_mem (h121 hu hx) (h126 hu hx)) (by decide +kernel))

def m128 : Model dimension := ⟨-380208849637936012872216122,![0, 0, 0, -908030528037379016916, 386361901272613694934, -286389082290323421613, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -605258, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 67696773540526673, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11⟩

def v128 (x : Fin dimension → ℝ) : ℝ := v21 x*v123 x

theorem h128 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m128.Mem u ((D : ℝ)*v128 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h123 hu hx) (by decide +kernel)

def m129 : Model dimension := ⟨759732350954284197702949084,![0, 0, 0, -233126465117215559959, -915121110179194024825, -138787333224653894475, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1209426, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 67696773540526673, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10⟩

def v129 (x : Fin dimension → ℝ) : ℝ := v21 x*v125 x

theorem h129 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m129.Mem u ((D : ℝ)*v129 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h125 hu hx) (by decide +kernel)

def m130 : Model dimension := ⟨-812711193101993426627932730,![0, 0, 0, -1567725889073110452411, -87699930590013928280, 186515405564177163939, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1293763, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 67696773540526673, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],12⟩

def v130 (x : Fin dimension → ℝ) : ℝ := v21 x*v127 x

theorem h130 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m130.Mem u ((D : ℝ)*v130 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h127 hu hx) (by decide +kernel)

def m131 : Model dimension := ⟨-48469239331121250512264393,![0, 0, 0, 0, 0, 0, -76975636390033967708, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v131 (x : Fin dimension → ℝ) : ℝ := v30 x*v6 x

theorem h131 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m131.Mem u ((D : ℝ)*v131 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h30 hu hx) (h6 hu hx) (by decide +kernel)

def m132 : Model dimension := ⟨-34375429246756753414712321,![0, 0, 0, 0, 0, 0, 0, 32532054282430921921, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v132 (x : Fin dimension → ℝ) : ℝ := v38 x*v7 x

theorem h132 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m132.Mem u ((D : ℝ)*v132 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h38 hu hx) (h7 hu hx) (by decide +kernel)

def m133 : Model dimension := ⟨-82844668577878003926976714,![0, 0, 0, 0, 0, 0, -76975636390033967708, 32532054282430921921, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v133 (x : Fin dimension → ℝ) : ℝ := v131 x+v132 x

theorem h133 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m133.Mem u ((D : ℝ)*v133 x) := by simpa only [v133,mul_add,mul_neg] using (round_mem (b := m133) hu (add_mem (h131 hu hx) (h132 hu hx)) (by decide +kernel))

def m134 : Model dimension := ⟨36021508895993354353901568,![0, 0, 0, 0, 0, 0, 0, 0, -24077728505053315072, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v134 (x : Fin dimension → ℝ) : ℝ := v35 x*v8 x

theorem h134 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m134.Mem u ((D : ℝ)*v134 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h35 hu hx) (h8 hu hx) (by decide +kernel)

def m135 : Model dimension := ⟨-46823159681884649573075146,![0, 0, 0, 0, 0, 0, -76975636390033967708, 32532054282430921921, -24077728505053315072, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v135 (x : Fin dimension → ℝ) : ℝ := v133 x+v134 x

theorem h135 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m135.Mem u ((D : ℝ)*v135 x) := by simpa only [v135,mul_add,mul_neg] using (round_mem (b := m135) hu (add_mem (h133 hu hx) (h134 hu hx)) (by decide +kernel))

def m136 : Model dimension := ⟨-12443923506192370021372655,![0, 0, 0, 0, 0, 0, -19762615306055013288, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v136 (x : Fin dimension → ℝ) : ℝ := v32 x*v6 x

theorem h136 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m136.Mem u ((D : ℝ)*v136 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h32 hu hx) (h6 hu hx) (by decide +kernel)

def m137 : Model dimension := ⟨81420245815029524747780096,![0, 0, 0, 0, 0, 0, 0, -77054102729300901888, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v137 (x : Fin dimension → ℝ) : ℝ := v35 x*v7 x

theorem h137 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m137.Mem u ((D : ℝ)*v137 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h35 hu hx) (h7 hu hx) (by decide +kernel)

def m138 : Model dimension := ⟨68976322308837154726407441,![0, 0, 0, 0, 0, 0, -19762615306055013288, -77054102729300901888, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v138 (x : Fin dimension → ℝ) : ℝ := v136 x+v137 x

theorem h138 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m138.Mem u ((D : ℝ)*v138 x) := by simpa only [v138,mul_add,mul_neg] using (round_mem (b := m138) hu (add_mem (h136 hu hx) (h137 hu hx)) (by decide +kernel))

def m139 : Model dimension := ⟨17456423682153692026156573,![0, 0, 0, 0, 0, 0, 0, 0, -11668334919052504879, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v139 (x : Fin dimension → ℝ) : ℝ := v46 x*v8 x

theorem h139 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m139.Mem u ((D : ℝ)*v139 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h46 hu hx) (h8 hu hx) (by decide +kernel)

def m140 : Model dimension := ⟨86432745990990846752564014,![0, 0, 0, 0, 0, 0, -19762615306055013288, -77054102729300901888, -11668334919052504879, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v140 (x : Fin dimension → ℝ) : ℝ := v138 x+v139 x

theorem h140 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m140.Mem u ((D : ℝ)*v140 x) := by simpa only [v140,mul_add,mul_neg] using (round_mem (b := m140) hu (add_mem (h138 hu hx) (h139 hu hx)) (by decide +kernel))

def m141 : Model dimension := ⟨-83682738604964014315274240,![0, 0, 0, 0, 0, 0, -132899384184104026112, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v141 (x : Fin dimension → ℝ) : ℝ := v35 x*v6 x

theorem h141 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m141.Mem u ((D : ℝ)*v141 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h35 hu hx) (h6 hu hx) (by decide +kernel)

def m142 : Model dimension := ⟨7802846887885405467522561,![0, 0, 0, 0, 0, 0, 0, -7384420909831538890, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v142 (x : Fin dimension → ℝ) : ℝ := v42 x*v7 x

theorem h142 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m142.Mem u ((D : ℝ)*v142 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h42 hu hx) (h7 hu hx) (by decide +kernel)

def m143 : Model dimension := ⟨-75879891717078608847751679,![0, 0, 0, 0, 0, 0, -132899384184104026112, -7384420909831538890, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v143 (x : Fin dimension → ℝ) : ℝ := v141 x+v142 x

theorem h143 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m143.Mem u ((D : ℝ)*v143 x) := by simpa only [v143,mul_add,mul_neg] using (round_mem (b := m143) hu (add_mem (h141 hu hx) (h142 hu hx)) (by decide +kernel))

def m144 : Model dimension := ⟨-23459575648065214380895947,![0, 0, 0, 0, 0, 0, 0, 0, 15681000341457173692, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v144 (x : Fin dimension → ℝ) : ℝ := v49 x*v8 x

theorem h144 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m144.Mem u ((D : ℝ)*v144 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h49 hu hx) (h8 hu hx) (by decide +kernel)

def m145 : Model dimension := ⟨-99339467365143823228647626,![0, 0, 0, 0, 0, 0, -132899384184104026112, -7384420909831538890, 15681000341457173692, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v145 (x : Fin dimension → ℝ) : ℝ := v143 x+v144 x

theorem h145 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m145.Mem u ((D : ℝ)*v145 x) := by simpa only [v145,mul_add,mul_neg] using (round_mem (b := m145) hu (add_mem (h143 hu hx) (h144 hu hx)) (by decide +kernel))

def m146 : Model dimension := scale D (seed 50)

def v146 (x : Fin dimension → ℝ) : ℝ := x 50

theorem h146 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m146.Mem u ((D : ℝ)*v146 x) := by exact scale_mem D (hx 50)

def m147 : Model dimension := ⟨-46823159681884649573075146,![0, 0, 0, 0, 0, 0, -76975636390033967708, 32532054282430921921, -24077728505053315072, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8134706602192807, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v147 (x : Fin dimension → ℝ) : ℝ := v135 x+v146 x

theorem h147 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m147.Mem u ((D : ℝ)*v147 x) := by simpa only [v147,mul_add,mul_neg] using (round_mem (b := m147) hu (add_mem (h135 hu hx) (h146 hu hx)) (by decide +kernel))

def m148 : Model dimension := scale D (seed 51)

def v148 (x : Fin dimension → ℝ) : ℝ := x 51

theorem h148 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m148.Mem u ((D : ℝ)*v148 x) := by exact scale_mem D (hx 51)

def m149 : Model dimension := ⟨86432745990990846752564014,![0, 0, 0, 0, 0, 0, -19762615306055013288, -77054102729300901888, -11668334919052504879, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8134706602192807, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v149 (x : Fin dimension → ℝ) : ℝ := v140 x+v148 x

theorem h149 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m149.Mem u ((D : ℝ)*v149 x) := by simpa only [v149,mul_add,mul_neg] using (round_mem (b := m149) hu (add_mem (h140 hu hx) (h148 hu hx)) (by decide +kernel))

def m150 : Model dimension := scale D (seed 52)

def v150 (x : Fin dimension → ℝ) : ℝ := x 52

theorem h150 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m150.Mem u ((D : ℝ)*v150 x) := by exact scale_mem D (hx 52)

def m151 : Model dimension := ⟨-99339467365143823228647626,![0, 0, 0, 0, 0, 0, -132899384184104026112, -7384420909831538890, 15681000341457173692, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8134706602192807, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v151 (x : Fin dimension → ℝ) : ℝ := v145 x+v150 x

theorem h151 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m151.Mem u ((D : ℝ)*v151 x) := by simpa only [v151,mul_add,mul_neg] using (round_mem (b := m151) hu (add_mem (h145 hu hx) (h150 hu hx)) (by decide +kernel))

def m152 : Model dimension := ⟨-147099294474470615276195051,![0, 0, 0, 0, 0, 0, -241826093788329865241, 102202462739869356936, -75642414986605049473, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -234169, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 25555934500557311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v152 (x : Fin dimension → ℝ) : ℝ := v21 x*v147 x

theorem h152 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m152.Mem u ((D : ℝ)*v152 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h147 hu hx) (by decide +kernel)

def m153 : Model dimension := ⟨271536479834889497515553287,![0, 0, 0, 0, 0, 0, -62086087061223633041, -242072603063324949983, -36657155261320604089, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 432262, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 25555934500557311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9⟩

def v153 (x : Fin dimension → ℝ) : ℝ := v21 x*v149 x

theorem h153 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m153.Mem u ((D : ℝ)*v153 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h149 hu hx) (by decide +kernel)

def m154 : Model dimension := ⟨-312084140885858849508126517,![0, 0, 0, 0, 0, 0, -417515729019388766009, -23198842481341619567, 49263315473660896159, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -496810, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 25555934500557311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],8⟩

def v154 (x : Fin dimension → ℝ) : ℝ := v21 x*v151 x

theorem h154 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m154.Mem u ((D : ℝ)*v154 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h151 hu hx) (by decide +kernel)

def m155 : Model dimension := ⟨4635029367544526462707147,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1905396132388054434, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v155 (x : Fin dimension → ℝ) : ℝ := -(v67 x)

theorem h155 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m155.Mem u ((D : ℝ)*v155 x) := by simpa only [v155,mul_add,mul_neg] using (round_mem (b := m155) hu (neg_mem (h67 hu hx)) (by decide +kernel))

def m156 : Model dimension := ⟨725624032306826769714451,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1306110252725844410, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v156 (x : Fin dimension → ℝ) : ℝ := -(v68 x)

theorem h156 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m156.Mem u ((D : ℝ)*v156 x) := by simpa only [v156,mul_add,mul_neg] using (round_mem (b := m156) hu (neg_mem (h68 hu hx)) (by decide +kernel))

def m157 : Model dimension := ⟨5360653399851353232421598,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1905396132388054434, -1306110252725844410, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v157 (x : Fin dimension → ℝ) : ℝ := v155 x+v156 x

theorem h157 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m157.Mem u ((D : ℝ)*v157 x) := by simpa only [v157,mul_add,mul_neg] using (round_mem (b := m157) hu (add_mem (h155 hu hx) (h156 hu hx)) (by decide +kernel))

def m158 : Model dimension := ⟨-2296243503691349554156446,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1905396132388054434, -1306110252725844410, 2506233082969063508, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v158 (x : Fin dimension → ℝ) : ℝ := v157 x+v69 x

theorem h158 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m158.Mem u ((D : ℝ)*v158 x) := by simpa only [v158,mul_add,mul_neg] using (round_mem (b := m158) hu (add_mem (h157 hu hx) (h69 hu hx)) (by decide +kernel))

def m159 : Model dimension := ⟨2296243503691349554156446,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1905396132388054434, 1306110252725844410, -2506233082969063508, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v159 (x : Fin dimension → ℝ) : ℝ := -(v158 x)

theorem h159 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m159.Mem u ((D : ℝ)*v159 x) := by simpa only [v159,mul_add,mul_neg] using (round_mem (b := m159) hu (neg_mem (h158 hu hx)) (by decide +kernel))

def m160 : Model dimension := ⟨7213861722050031031339057,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11484, 0, 0, 0, 0, 0, 0, 5985978491688716910, 4103266374741821017, -7873563441639308669, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2⟩

def v160 (x : Fin dimension → ℝ) : ℝ := v159 x*v21 x

theorem h160 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m160.Mem u ((D : ℝ)*v160 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h159 hu hx) (h21 hu hx) (by decide +kernel)

def m161 : Model dimension := ⟨600108673963481523608372,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -58167519641240, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5639⟩

def v161 (x : Fin dimension → ℝ) : ℝ := (v76 x)⁻¹

theorem h161 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m161.Mem u ((D : ℝ)*v161 x) := by exact scaled_inverse_mem (d := D) (by decide +kernel) hu (h76 hu hx) (l := 2435394955278015107432448) (by decide +kernel) (by decide +kernel) (by decide +kernel)

def m162 : Model dimension := ⟨3580948410511535347288735,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5701, 0, 0, 0, 0, 0, 0, 2971429310829294123, 2036854290902811957, -3908423196582651898, 0, 0, 0, 0, 0, 0, -347095277971890, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],864314973⟩

def v162 (x : Fin dimension → ℝ) : ℝ := v160 x*v161 x

theorem h162 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m162.Mem u ((D : ℝ)*v162 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h160 hu hx) (h161 hu hx) (by decide +kernel)

def m163 : Model dimension := ⟨-258720763177532766433859,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -425173466072467414, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v163 (x : Fin dimension → ℝ) : ℝ := -(v70 x)

theorem h163 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m163.Mem u ((D : ℝ)*v163 x) := by simpa only [v163,mul_add,mul_neg] using (round_mem (b := m163) hu (neg_mem (h70 hu hx)) (by decide +kernel))

def m164 : Model dimension := ⟨1683441122898674868074567,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -297460504399389950, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v164 (x : Fin dimension → ℝ) : ℝ := -(v71 x)

theorem h164 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m164.Mem u ((D : ℝ)*v164 x) := by simpa only [v164,mul_add,mul_neg] using (round_mem (b := m164) hu (neg_mem (h71 hu hx)) (by decide +kernel))

def m165 : Model dimension := ⟨1424720359721142101640708,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -425173466072467414, -297460504399389950, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v165 (x : Fin dimension → ℝ) : ℝ := v163 x+v164 x

theorem h165 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m165.Mem u ((D : ℝ)*v165 x) := by simpa only [v165,mul_add,mul_neg] using (round_mem (b := m165) hu (add_mem (h163 hu hx) (h164 hu hx)) (by decide +kernel))

def m166 : Model dimension := ⟨1753683324579928352212367,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -425173466072467414, -297460504399389950, 551980136569130813, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v166 (x : Fin dimension → ℝ) : ℝ := v165 x+v72 x

theorem h166 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m166.Mem u ((D : ℝ)*v166 x) := by simpa only [v166,mul_add,mul_neg] using (round_mem (b := m166) hu (add_mem (h165 hu hx) (h72 hu hx)) (by decide +kernel))

def m167 : Model dimension := ⟨-1753683324579928352212367,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 425173466072467414, 297460504399389950, -551980136569130813, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v167 (x : Fin dimension → ℝ) : ℝ := -(v166 x)

theorem h167 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m167.Mem u ((D : ℝ)*v167 x) := by simpa only [v167,mul_add,mul_neg] using (round_mem (b := m167) hu (neg_mem (h166 hu hx)) (by decide +kernel))

def m168 : Model dimension := ⟨-5509358649223227789822833,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -8770, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1335721837514572829, 934499735354237839, -1734096741973072141, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1⟩

def v168 (x : Fin dimension → ℝ) : ℝ := v167 x*v21 x

theorem h168 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m168.Mem u ((D : ℝ)*v168 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h167 hu hx) (h21 hu hx) (by decide +kernel)

def m169 : Model dimension := ⟨-2734836050096535286883743,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4353, 0, 0, 0, 0, 0, 0, 0, 0, 0, 663049996690827030, 463884043093250717, -860802606301834223, 0, 0, 0, 265083036725515, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],192693656⟩

def v169 (x : Fin dimension → ℝ) : ℝ := v168 x*v161 x

theorem h169 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m169.Mem u ((D : ℝ)*v169 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h168 hu hx) (h161 hu hx) (by decide +kernel)

def m170 : Model dimension := ⟨2955112462060244682066777,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -967258761559508061, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -244008722182936, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],79868222⟩

def v170 (x : Fin dimension → ℝ) : ℝ := v82 x*v69 x

theorem h170 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m170.Mem u ((D : ℝ)*v170 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h82 hu hx) (h69 hu hx) (by decide +kernel)

def m171 : Model dimension := ⟨-698033447347209611104989,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1256447694307131996, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11514363994775, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],20725650⟩

def v171 (x : Fin dimension → ℝ) : ℝ := v78 x*v68 x

theorem h171 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m171.Mem u ((D : ℝ)*v171 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h78 hu hx) (h68 hu hx) (by decide +kernel)

def m172 : Model dimension := ⟨698033447347209611104989,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1256447694307131996, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11514363994775, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],20725650⟩

def v172 (x : Fin dimension → ℝ) : ℝ := -(v171 x)

theorem h172 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m172.Mem u ((D : ℝ)*v172 x) := by simpa only [v172,mul_add,mul_neg] using (round_mem (b := m172) hu (neg_mem (h171 hu hx)) (by decide +kernel))

def m173 : Model dimension := ⟨3653145909407454293171766,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1256447694307131996, -967258761559508061, 0, 0, 0, 0, 0, 0, 0, 0, 11514363994775, 0, 0, 0, -244008722182936, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],100593872⟩

def v173 (x : Fin dimension → ℝ) : ℝ := v170 x+v172 x

theorem h173 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m173.Mem u ((D : ℝ)*v173 x) := by simpa only [v173,mul_add,mul_neg] using (round_mem (b := m173) hu (add_mem (h170 hu hx) (h172 hu hx)) (by decide +kernel))

def m174 : Model dimension := ⟨-1849660306679301602173564,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 760369636329944430, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -199133510481349, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],81861019⟩

def v174 (x : Fin dimension → ℝ) : ℝ := v80 x*v67 x

theorem h174 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m174.Mem u ((D : ℝ)*v174 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h80 hu hx) (h67 hu hx) (by decide +kernel)

def m175 : Model dimension := ⟨-7063666224281698668328591,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2312058553401055953, 0, 0, 0, 0, 0, 0, 0, 0, 0, -295506245219568, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],96724241⟩

def v175 (x : Fin dimension → ℝ) : ℝ := v79 x*v69 x

theorem h175 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m175.Mem u ((D : ℝ)*v175 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h79 hu hx) (h69 hu hx) (by decide +kernel)

def m176 : Model dimension := ⟨7063666224281698668328591,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2312058553401055953, 0, 0, 0, 0, 0, 0, 0, 0, 0, 295506245219568, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],96724241⟩

def v176 (x : Fin dimension → ℝ) : ℝ := -(v175 x)

theorem h176 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m176.Mem u ((D : ℝ)*v176 x) := by simpa only [v176,mul_add,mul_neg] using (round_mem (b := m176) hu (neg_mem (h175 hu hx)) (by decide +kernel))

def m177 : Model dimension := ⟨5214005917602397066155027,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 760369636329944430, 0, -2312058553401055953, 0, 0, 0, 0, 0, 0, 0, 0, 0, 295506245219568, -199133510481349, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],178585260⟩

def v177 (x : Fin dimension → ℝ) : ℝ := v174 x+v176 x

theorem h177 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m177.Mem u ((D : ℝ)*v177 x) := by simpa only [v177,mul_add,mul_neg] using (round_mem (b := m177) hu (add_mem (h174 hu hx) (h176 hu hx)) (by decide +kernel))

def m178 : Model dimension := ⟨198190672449005851713083,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -356739658218512262, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -9904765047265, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],17828401⟩

def v178 (x : Fin dimension → ℝ) : ℝ := v81 x*v68 x

theorem h178 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m178.Mem u ((D : ℝ)*v178 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h81 hu hx) (h68 hu hx) (by decide +kernel)

def m179 : Model dimension := ⟨4249971057300890011203959,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1747104014495652263, 0, 0, 0, 0, 0, 0, 0, 0, 0, -242508954895821, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],99692061⟩

def v179 (x : Fin dimension → ℝ) : ℝ := v77 x*v67 x

theorem h179 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m179.Mem u ((D : ℝ)*v179 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h77 hu hx) (h67 hu hx) (by decide +kernel)

def m180 : Model dimension := ⟨-4249971057300890011203959,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1747104014495652263, 0, 0, 0, 0, 0, 0, 0, 0, 0, 242508954895821, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],99692061⟩

def v180 (x : Fin dimension → ℝ) : ℝ := -(v179 x)

theorem h180 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m180.Mem u ((D : ℝ)*v180 x) := by simpa only [v180,mul_add,mul_neg] using (round_mem (b := m180) hu (neg_mem (h179 hu hx)) (by decide +kernel))

def m181 : Model dimension := ⟨-4051780384851884159490876,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1747104014495652263, -356739658218512262, 0, 0, 0, 0, 0, 0, 0, 0, 242508954895821, 0, 0, 0, -9904765047265, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],117520462⟩

def v181 (x : Fin dimension → ℝ) : ℝ := v178 x+v180 x

theorem h181 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m181.Mem u ((D : ℝ)*v181 x) := by simpa only [v181,mul_add,mul_neg] using (round_mem (b := m181) hu (add_mem (h178 hu hx) (h180 hu hx)) (by decide +kernel))

def m182 : Model dimension := ⟨10820950984262557619966750,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 17227, 0, 0, 0, 0, 0, 0, 8979099176994771865, 2433277128606893910, -14675626618053832511, 0, 0, 0, 0, 0, 0, -1048856492536367, 0, 34106595107948, 0, 0, 0, -722776064234009, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],16406884686228⟩

def v182 (x : Fin dimension → ℝ) : ℝ := v162 x*v173 x

theorem h182 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m182.Mem u ((D : ℝ)*v182 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h162 hu hx) (h173 hu hx) (by decide +kernel)

def m183 : Model dimension := ⟨15444360522457737791337490,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 24588, 0, 0, 0, 0, 0, 0, 15067834730194450332, 8784798995728704929, -23705262649136612498, 0, 0, 0, 0, 0, 0, -1496995765955418, 0, 0, 875316418878840, -589851599054341, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],22670178838895⟩

def v183 (x : Fin dimension → ℝ) : ℝ := v162 x*v177 x

theorem h183 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m183.Mem u ((D : ℝ)*v183 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h162 hu hx) (h177 hu hx) (by decide +kernel)

def m184 : Model dimension := ⟨-12001742616021132718991852,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -19107, 0, 0, 0, 0, 0, 0, -4783825077645462562, -7883322880624238425, 13099292104342492754, 0, 0, 0, 0, 0, 0, 1163308629978241, 718333616901183, 0, 0, 0, -29338816391398, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],15523087312377⟩

def v184 (x : Fin dimension → ℝ) : ℝ := v162 x*v181 x

theorem h184 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m184.Mem u ((D : ℝ)*v184 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h162 hu hx) (h181 hu hx) (by decide +kernel)

def m185 : Model dimension := ⟨21641901968525115239933500,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 34454, 0, 0, 0, 0, 0, 0, 17958198353989543730, 4866554257213787820, -29351253236107665022, 0, 0, 0, 0, 0, 0, -2097712985072734, 0, 68213190215896, 0, 0, 0, -1445552128468018, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],32813769372456⟩

def v185 (x : Fin dimension → ℝ) : ℝ := v182 x+v182 x

theorem h185 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m185.Mem u ((D : ℝ)*v185 x) := by simpa only [v185,mul_add,mul_neg] using (round_mem (b := m185) hu (add_mem (h182 hu hx) (h182 hu hx)) (by decide +kernel))

def m186 : Model dimension := ⟨30888721044915475582674980,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 49176, 0, 0, 0, 0, 0, 0, 30135669460388900664, 17569597991457409858, -47410525298273224996, 0, 0, 0, 0, 0, 0, -2993991531910836, 0, 0, 1750632837757680, -1179703198108682, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],45340357677790⟩

def v186 (x : Fin dimension → ℝ) : ℝ := v183 x+v183 x

theorem h186 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m186.Mem u ((D : ℝ)*v186 x) := by simpa only [v186,mul_add,mul_neg] using (round_mem (b := m186) hu (add_mem (h183 hu hx) (h183 hu hx)) (by decide +kernel))

def m187 : Model dimension := ⟨-24003485232042265437983704,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -38214, 0, 0, 0, 0, 0, 0, -9567650155290925124, -15766645761248476850, 26198584208684985508, 0, 0, 0, 0, 0, 0, 2326617259956482, 1436667233802366, 0, 0, 0, -58677632782796, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],31046174624754⟩

def v187 (x : Fin dimension → ℝ) : ℝ := v184 x+v184 x

theorem h187 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m187.Mem u ((D : ℝ)*v187 x) := by simpa only [v187,mul_add,mul_neg] using (round_mem (b := m187) hu (add_mem (h184 hu hx) (h184 hu hx)) (by decide +kernel))

def m188 : Model dimension := ⟨10607095415360354030253247,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 33774, 0, 0, 0, 0, 0, 0, 17603288630155065477, 12066695933050881805, -23154211129133696707, 0, 0, 0, 0, 0, 0, -2056255667276110, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],65777435638409⟩

def v188 (x : Fin dimension → ℝ) : ℝ := v162 x*v162 x

theorem h188 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m188.Mem u ((D : ℝ)*v188 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h162 hu hx) (h162 hu hx) (by decide +kernel)

def m189 : Model dimension := ⟨-202134862563548714690987,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -8737293737044, 0, 0, 0, 0, 0, 0, 16690623506209, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],723⟩

def v189 (x : Fin dimension → ℝ) : ℝ := v82 x*v75 x

theorem h189 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m189.Mem u ((D : ℝ)*v189 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h82 hu hx) (h75 hu hx) (by decide +kernel)

def m190 : Model dimension := ⟨-482296333718952994764315,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 31165096008468, 0, 0, 0, -7955686881324, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],515⟩

def v190 (x : Fin dimension → ℝ) : ℝ := v78 x*v74 x

theorem h190 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m190.Mem u ((D : ℝ)*v190 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h78 hu hx) (h74 hu hx) (by decide +kernel)

def m191 : Model dimension := ⟨482296333718952994764315,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -31165096008468, 0, 0, 0, 7955686881324, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],515⟩

def v191 (x : Fin dimension → ℝ) : ℝ := -(v190 x)

theorem h191 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m191.Mem u ((D : ℝ)*v191 x) := by simpa only [v191,mul_add,mul_neg] using (round_mem (b := m191) hu (neg_mem (h190 hu hx)) (by decide +kernel))

def m192 : Model dimension := ⟨280161471155404280073328,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -31165096008468, -8737293737044, 0, 0, 7955686881324, 0, 0, 0, 16690623506209, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1238⟩

def v192 (x : Fin dimension → ℝ) : ℝ := v189 x+v191 x

theorem h192 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m192.Mem u ((D : ℝ)*v192 x) := by simpa only [v192,mul_add,mul_neg] using (round_mem (b := m192) hu (add_mem (h189 hu hx) (h191 hu hx)) (by decide +kernel))

def m193 : Model dimension := ⟨99723199537511378857133,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8022714003207, 0, 0, 0, 0, 0, 0, 10736150161533, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],865⟩

def v193 (x : Fin dimension → ℝ) : ℝ := v80 x*v73 x

theorem h193 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m193.Mem u ((D : ℝ)*v193 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h80 hu hx) (h73 hu hx) (by decide +kernel)

def m194 : Model dimension := ⟨483167128077595979199021,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 20884933299275, 0, 0, 0, 20213144180132, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],875⟩

def v194 (x : Fin dimension → ℝ) : ℝ := v79 x*v75 x

theorem h194 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m194.Mem u ((D : ℝ)*v194 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h79 hu hx) (h75 hu hx) (by decide +kernel)

def m195 : Model dimension := ⟨-483167128077595979199021,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -20884933299275, 0, 0, 0, -20213144180132, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],875⟩

def v195 (x : Fin dimension → ℝ) : ℝ := -(v194 x)

theorem h195 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m195.Mem u ((D : ℝ)*v195 x) := by simpa only [v195,mul_add,mul_neg] using (round_mem (b := m195) hu (neg_mem (h194 hu hx)) (by decide +kernel))

def m196 : Model dimension := ⟨-383443928540084600341888,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8022714003207, 0, -20884933299275, 0, 0, 0, -20213144180132, 10736150161533, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1740⟩

def v196 (x : Fin dimension → ℝ) : ℝ := v193 x+v195 x

theorem h196 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m196.Mem u ((D : ℝ)*v196 x) := by simpa only [v196,mul_add,mul_neg] using (round_mem (b := m196) hu (add_mem (h193 hu hx) (h195 hu hx)) (by decide +kernel))

def m197 : Model dimension := ⟨136937040857733530018435,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -8848618011543, 0, 0, 0, 0, 0, 0, -6843557263335, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],443⟩

def v197 (x : Fin dimension → ℝ) : ℝ := v81 x*v74 x

theorem h197 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m197.Mem u ((D : ℝ)*v197 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h81 hu hx) (h74 hu hx) (by decide +kernel)

def m198 : Model dimension := ⟨-229134349829213196958302,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -18433818464669, 0, 0, 0, 13074708264744, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1053⟩

def v198 (x : Fin dimension → ℝ) : ℝ := v77 x*v73 x

theorem h198 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m198.Mem u ((D : ℝ)*v198 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h77 hu hx) (h73 hu hx) (by decide +kernel)

def m199 : Model dimension := ⟨229134349829213196958302,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 18433818464669, 0, 0, 0, -13074708264744, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1053⟩

def v199 (x : Fin dimension → ℝ) : ℝ := -(v198 x)

theorem h199 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m199.Mem u ((D : ℝ)*v199 x) := by simpa only [v199,mul_add,mul_neg] using (round_mem (b := m199) hu (neg_mem (h198 hu hx)) (by decide +kernel))

def m200 : Model dimension := ⟨366071390686946726976737,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 18433818464669, -8848618011543, 0, 0, -13074708264744, 0, 0, 0, -6843557263335, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1496⟩

def v200 (x : Fin dimension → ℝ) : ℝ := v197 x+v199 x

theorem h200 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m200.Mem u ((D : ℝ)*v200 x) := by simpa only [v200,mul_add,mul_neg] using (round_mem (b := m200) hu (add_mem (h197 hu hx) (h199 hu hx)) (by decide +kernel))

def m201 : Model dimension := ⟨2458132176546939193048999,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7827, 0, 0, 0, 0, 0, 0, 4079458937662154454, 2796386039356917991, -5365852683540809819, 0, 0, 0, 0, -273442043860113, -76660872683155, -476525195730662, 0, 69803066884480, 0, 0, 0, 146443258304013, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],15246355666752⟩

def v201 (x : Fin dimension → ℝ) : ℝ := v188 x*v192 x

theorem h201 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m201.Mem u ((D : ℝ)*v201 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h188 hu hx) (h192 hu hx) (by decide +kernel)

def m202 : Model dimension := ⟨-3364330772389169005705518,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -10712, 0, 0, 0, 0, 0, 0, -5583365032044173439, -3827283045822129119, 7343992107333544308, 0, 0, 0, 70391161758205, 0, -183244063990182, 652197792743398, 0, 0, -177349797220347, 94198806336454, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],20865730520011⟩

def v202 (x : Fin dimension → ℝ) : ℝ := v188 x*v196 x

theorem h202 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m202.Mem u ((D : ℝ)*v202 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h188 hu hx) (h196 hu hx) (by decide +kernel)

def m203 : Model dimension := ⟨3211904408731940129971379,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10227, 0, 0, 0, 0, 0, 0, 5330401787231877949, 3653881892121850785, -7011260848910553321, 0, 0, 0, 161738022425979, -77637630051141, 0, -622648933056647, -114717276975976, 0, 0, 0, -60045259762767, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],19919940830449⟩

def v203 (x : Fin dimension → ℝ) : ℝ := v188 x*v200 x

theorem h203 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m203.Mem u ((D : ℝ)*v203 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h188 hu hx) (h200 hu hx) (by decide +kernel)

def m204 : Model dimension := ⟨24100034145072054432982499,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 42281, 0, 0, 0, 0, 0, 0, 22037657291651698184, 7662940296570705811, -34717105919648474841, 0, 0, 0, 0, -273442043860113, -76660872683155, -2574238180803396, 0, 138016257100376, 0, 0, 0, -1299108870164005, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],48060125039208⟩

def v204 (x : Fin dimension → ℝ) : ℝ := v185 x+v201 x

theorem h204 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m204.Mem u ((D : ℝ)*v204 x) := by simpa only [v204,mul_add,mul_neg] using (round_mem (b := m204) hu (add_mem (h185 hu hx) (h201 hu hx)) (by decide +kernel))

def m205 : Model dimension := ⟨27524390272526306576969462,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 38464, 0, 0, 0, 0, 0, 0, 24552304428344727225, 13742314945635280739, -40066533190939680688, 0, 0, 0, 70391161758205, 0, -183244063990182, -2341793739167438, 0, 0, 1573283040537333, -1085504391772228, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],66206088197801⟩

def v205 (x : Fin dimension → ℝ) : ℝ := v186 x+v202 x

theorem h205 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m205.Mem u ((D : ℝ)*v205 x) := by simpa only [v205,mul_add,mul_neg] using (round_mem (b := m205) hu (add_mem (h186 hu hx) (h202 hu hx)) (by decide +kernel))

def m206 : Model dimension := ⟨-20791580823310325308012325,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -27987, 0, 0, 0, 0, 0, 0, -4237248368059047175, -12112763869126626065, 19187323359774432187, 0, 0, 0, 161738022425979, -77637630051141, 0, 1703968326899835, 1321949956826390, 0, 0, 0, -118722892545563, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],50966115455203⟩

def v206 (x : Fin dimension → ℝ) : ℝ := v187 x+v203 x

theorem h206 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m206.Mem u ((D : ℝ)*v206 x) := by simpa only [v206,mul_add,mul_neg] using (round_mem (b := m206) hu (add_mem (h187 hu hx) (h203 hu hx)) (by decide +kernel))

def m207 : Model dimension := ⟨-1494451958928651783188046322,![-3250437928296597835172, 1397107424769615290624, -1038596944500753429447, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2375118, 0, 0, 0, 0, 0, 0, 22037657291651698184, 7662940296570705811, -34717105919648474841, 0, 0, 0, 0, -273442043860113, -76660872683155, -2574238180803396, 0, 138016257100376, 0, 0, 0, -1299108870164005, 256733243229623377, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],48060125039225⟩

def v207 (x : Fin dimension → ℝ) : ℝ := v104 x+v204 x

theorem h207 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m207.Mem u ((D : ℝ)*v207 x) := by simpa only [v207,mul_add,mul_neg] using (round_mem (b := m207) hu (add_mem (h104 hu hx) (h204 hu hx)) (by decide +kernel))

def m208 : Model dimension := ⟨2989501766361910695325497699,![-834512806463174284830, -3309131913326646727709, -503315625965130607362, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4753667, 0, 0, 0, 0, 0, 0, 24552304428344727225, 13742314945635280739, -40066533190939680688, 0, 0, 0, 70391161758205, 0, -183244063990182, -2341793739167438, 0, 0, 1573283040537333, -1085504391772228, 0, 0, 0, 256733243229623377, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],66206088197817⟩

def v208 (x : Fin dimension → ℝ) : ℝ := v105 x+v205 x

theorem h208 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m208.Mem u ((D : ℝ)*v208 x) := by simpa only [v208,mul_add,mul_neg] using (round_mem (b := m208) hu (add_mem (h105 hu hx) (h205 hu hx)) (by decide +kernel))

def m209 : Model dimension := ⟨-3077595728963993158632245081,![-5611921112420985685291, -317128122041813066643, 676402636483529422787, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4894145, 0, 0, 0, 0, 0, 0, -4237248368059047175, -12112763869126626065, 19187323359774432187, 0, 0, 0, 161738022425979, -77637630051141, 0, 1703968326899835, 1321949956826390, 0, 0, 0, -118722892545563, 0, 0, 0, 256733243229623377, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],50966115455222⟩

def v209 (x : Fin dimension → ℝ) : ℝ := v106 x+v206 x

theorem h209 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m209.Mem u ((D : ℝ)*v209 x) := by simpa only [v209,mul_add,mul_neg] using (round_mem (b := m209) hu (add_mem (h106 hu hx) (h206 hu hx)) (by decide +kernel))

def m210 : Model dimension := ⟨1494451958928651783188046322,![3250437928296597835172, -1397107424769615290624, 1038596944500753429447, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2375118, 0, 0, 0, 0, 0, 0, -22037657291651698184, -7662940296570705811, 34717105919648474841, 0, 0, 0, 0, 273442043860113, 76660872683155, 2574238180803396, 0, -138016257100376, 0, 0, 0, 1299108870164005, -256733243229623377, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],48060125039225⟩

def v210 (x : Fin dimension → ℝ) : ℝ := -(v207 x)

theorem h210 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m210.Mem u ((D : ℝ)*v210 x) := by simpa only [v210,mul_add,mul_neg] using (round_mem (b := m210) hu (neg_mem (h207 hu hx)) (by decide +kernel))

def m211 : Model dimension := ⟨-2989501766361910695325497699,![834512806463174284830, 3309131913326646727709, 503315625965130607362, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4753667, 0, 0, 0, 0, 0, 0, -24552304428344727225, -13742314945635280739, 40066533190939680688, 0, 0, 0, -70391161758205, 0, 183244063990182, 2341793739167438, 0, 0, -1573283040537333, 1085504391772228, 0, 0, 0, -256733243229623377, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],66206088197817⟩

def v211 (x : Fin dimension → ℝ) : ℝ := -(v208 x)

theorem h211 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m211.Mem u ((D : ℝ)*v211 x) := by simpa only [v211,mul_add,mul_neg] using (round_mem (b := m211) hu (neg_mem (h208 hu hx)) (by decide +kernel))

def m212 : Model dimension := ⟨-1495049807433258912137451377,![4084950734759772120002, 1912024488557031437085, 1541912570465884036809, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2378549, 0, 0, 0, 0, 0, 0, -46589961719996425409, -21405255242205986550, 74783639110588155529, 0, 0, 0, -70391161758205, 273442043860113, 259904936673337, 4916031919970834, 0, -138016257100376, -1573283040537333, 1085504391772228, 0, 1299108870164005, -256733243229623377, -256733243229623377, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],114266213237042⟩

def v212 (x : Fin dimension → ℝ) : ℝ := v210 x+v211 x

theorem h212 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m212.Mem u ((D : ℝ)*v212 x) := by simpa only [v212,mul_add,mul_neg] using (round_mem (b := m212) hu (add_mem (h210 hu hx) (h211 hu hx)) (by decide +kernel))

def m213 : Model dimension := ⟨-4572645536397252070769696458,![-1526970377661213565289, 1594896366515218370442, 2218315206949413459596, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -7272694, 0, 0, 0, 0, 0, 0, -50827210088055472584, -33518019111332612615, 93970962470362587716, 0, 0, 0, 91346860667774, 195804413808972, 259904936673337, 6620000246870669, 1321949956826390, -138016257100376, -1573283040537333, 1085504391772228, -118722892545563, 1299108870164005, -256733243229623377, -256733243229623377, 256733243229623377, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],165232328692264⟩

def v213 (x : Fin dimension → ℝ) : ℝ := v212 x+v209 x

theorem h213 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m213.Mem u ((D : ℝ)*v213 x) := by simpa only [v213,mul_add,mul_neg] using (round_mem (b := m213) hu (add_mem (h212 hu hx) (h209 hu hx)) (by decide +kernel))

def m214 : Model dimension := ⟨4572645536397252070769696458,![1526970377661213565289, -1594896366515218370442, -2218315206949413459596, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7272694, 0, 0, 0, 0, 0, 0, 50827210088055472584, 33518019111332612615, -93970962470362587716, 0, 0, 0, -91346860667774, -195804413808972, -259904936673337, -6620000246870669, -1321949956826390, 138016257100376, 1573283040537333, -1085504391772228, 118722892545563, -1299108870164005, 256733243229623377, 256733243229623377, -256733243229623377, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],165232328692264⟩

def v214 (x : Fin dimension → ℝ) : ℝ := -(v213 x)

theorem h214 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m214.Mem u ((D : ℝ)*v214 x) := by simpa only [v214,mul_add,mul_neg] using (round_mem (b := m214) hu (neg_mem (h213 hu hx)) (by decide +kernel))

def m215 : Model dimension := ⟨14365389624615766614183378611,![4797118920709700663857, -5010514708281264338294, -6969042757498799177169, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 45716255, 0, 0, 0, 0, 0, 0, 159678389815100100566, 105299962603044825869, -295218485347653274092, 0, 0, 0, -286974626402369, -615137707962722, -816515439684676, -20797344142331511, -4153028272779131, 433590859382501, 4942614442169498, -3410212622631088, 372978967034071, -4081270882720575, 806551270862466324, 806551270862466324, -806551270862466324, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],519092669955183⟩

def v215 (x : Fin dimension → ℝ) : ℝ := v214 x*v21 x

theorem h215 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m215.Mem u ((D : ℝ)*v215 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h214 hu hx) (h21 hu hx) (by decide +kernel)

def m216 : Model dimension := ⟨7130954421459031382916694112,![2381281487783843133133, -2487210785538262778700, -3459420702364160704666, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22693469, 0, 0, 0, 0, 0, 0, 79264074948047413693, 52270718269762022665, -146545942602137686896, 0, 0, 0, -142453705361665, -305353288217567, -405316843953318, -701515126899567024, -2061556010529079, 215233748378096, 2453505211551028, -1692823613902988, 185146110449056, -2025935766924019, 400370647882371017, 400370647882371017, -400370647882371017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],258511048219500⟩

def v216 (x : Fin dimension → ℝ) : ℝ := v215 x*v161 x

theorem h216 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m216.Mem u ((D : ℝ)*v216 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h215 hu hx) (h161 hu hx) (by decide +kernel)

def m217 : Model dimension := ⟨266129598073397491874773492,![579981599600904469615, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -49601894494446028, -12734719780402742, -85638281693118362, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],322484676064⟩

def v217 (x : Fin dimension → ℝ) : ℝ := v37 x*v0 x

theorem h217 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m217.Mem u ((D : ℝ)*v217 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h37 hu hx) (h0 hu hx) (by decide +kernel)

def m218 : Model dimension := ⟨-610747701954069308048792670,![0, 724997977413980772136, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -39141031970891917, 92707858908397910, 8884586642114444, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],167059961304⟩

def v218 (x : Fin dimension → ℝ) : ℝ := v44 x*v1 x

theorem h218 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m218.Mem u ((D : ℝ)*v218 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h44 hu hx) (h1 hu hx) (by decide +kernel)

def m219 : Model dimension := ⟨-344618103880671816174019178,![579981599600904469615, 724997977413980772136, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -88742926465337945, 79973139127995168, -76753695051003918, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],489544637368⟩

def v219 (x : Fin dimension → ℝ) : ℝ := v217 x+v218 x

theorem h219 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m219.Mem u ((D : ℝ)*v219 x) := by simpa only [v219,mul_add,mul_neg] using (round_mem (b := m219) hu (add_mem (h217 hu hx) (h218 hu hx)) (by decide +kernel))

def m220 : Model dimension := ⟨328225770813954721139243663,![0, 0, -296460456631080487948, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 38241099357808545, 18532061896371257, -24905118934356428, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],73773550385⟩

def v220 (x : Fin dimension → ℝ) : ℝ := v51 x*v2 x

theorem h220 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m220.Mem u ((D : ℝ)*v220 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h51 hu hx) (h2 hu hx) (by decide +kernel)

def m221 : Model dimension := ⟨-16392333066717095034775515,![579981599600904469615, 724997977413980772136, -296460456631080487948, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -50501827107529400, 98505201024366425, -101658813985360346, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],563318187753⟩

def v221 (x : Fin dimension → ℝ) : ℝ := v219 x+v220 x

theorem h221 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m221.Mem u ((D : ℝ)*v221 x) := by simpa only [v221,mul_add,mul_neg] using (round_mem (b := m221) hu (add_mem (h219 hu hx) (h220 hu hx)) (by decide +kernel))

def m222 : Model dimension := scale D (seed 53)

def v222 (x : Fin dimension → ℝ) : ℝ := x 53

theorem h222 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m222.Mem u ((D : ℝ)*v222 x) := by exact scale_mem D (hx 53)

def m223 : Model dimension := ⟨-16392333066717095034775515,![579981599600904469615, 724997977413980772136, -296460456631080487948, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -50501827107529400, 98505201024366425, -101658813985360346, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 134572810280655707, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],563318187753⟩

def v223 (x : Fin dimension → ℝ) : ℝ := v221 x+v222 x

theorem h223 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m223.Mem u ((D : ℝ)*v223 x) := by simpa only [v223,mul_add,mul_neg] using (round_mem (b := m223) hu (add_mem (h221 hu hx) (h222 hu hx)) (by decide +kernel))

def m224 : Model dimension := ⟨-51498033137595471796169524,![1822065932523458439776, 2277648319711220838205, -931357992632077965182, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -81980, -158656169033876240, 309463215878535336, -319370583189059394, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 422772952150640971, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1769716280289⟩

def v224 (x : Fin dimension → ℝ) : ℝ := v21 x*v223 x

theorem h224 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m224.Mem u ((D : ℝ)*v224 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h223 hu hx) (by decide +kernel)

def m225 : Model dimension := ⟨-668991447607286532456711307,![-1457946552023834259656, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -44954691915966364, -11541603606053493, -77614829210968341, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],292271079848⟩

def v225 (x : Fin dimension → ℝ) : ℝ := v56 x*v0 x

theorem h225 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m225.Mem u ((D : ℝ)*v225 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h56 hu hx) (h0 hu hx) (by decide +kernel)

def m226 : Model dimension := ⟨373977693715120815355719188,![0, -443936294273274369238, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -35473907830707443, 84022057582550294, 8052189525577372, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],151408110019⟩

def v226 (x : Fin dimension → ℝ) : ℝ := v61 x*v1 x

theorem h226 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m226.Mem u ((D : ℝ)*v226 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h61 hu hx) (h1 hu hx) (by decide +kernel)

def m227 : Model dimension := ⟨-295013753892165717100992119,![-1457946552023834259656, -443936294273274369238, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -80428599746673807, 72480453976496801, -69562639685390969, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],443679189867⟩

def v227 (x : Fin dimension → ℝ) : ℝ := v225 x+v226 x

theorem h227 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m227.Mem u ((D : ℝ)*v227 x) := by simpa only [v227,mul_add,mul_neg] using (round_mem (b := m227) hu (add_mem (h225 hu hx) (h226 hu hx)) (by decide +kernel))

def m228 : Model dimension := ⟨289802004680092324309878814,![0, 0, -261755298576969547665, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 34658289923798029, 16795792612564191, -22571757797474117, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],66861704895⟩

def v228 (x : Fin dimension → ℝ) : ℝ := v66 x*v2 x

theorem h228 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m228.Mem u ((D : ℝ)*v228 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h66 hu hx) (h2 hu hx) (by decide +kernel)

def m229 : Model dimension := ⟨-5211749212073392791113305,![-1457946552023834259656, -443936294273274369238, -261755298576969547665, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -45770309822875778, 89276246589060992, -92134397482865086, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],510540894762⟩

def v229 (x : Fin dimension → ℝ) : ℝ := v227 x+v228 x

theorem h229 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m229.Mem u ((D : ℝ)*v229 x) := by simpa only [v229,mul_add,mul_neg] using (round_mem (b := m229) hu (add_mem (h227 hu hx) (h228 hu hx)) (by decide +kernel))

def m230 : Model dimension := scale D (seed 54)

def v230 (x : Fin dimension → ℝ) : ℝ := x 54

theorem h230 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m230.Mem u ((D : ℝ)*v230 x) := by exact scale_mem D (hx 54)

def m231 : Model dimension := ⟨-5211749212073392791113305,![-1457946552023834259656, -443936294273274369238, -261755298576969547665, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -45770309822875778, 89276246589060992, -92134397482865086, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 136932632252312061, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],510540894762⟩

def v231 (x : Fin dimension → ℝ) : ℝ := v229 x+v230 x

theorem h231 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m231.Mem u ((D : ℝ)*v231 x) := by simpa only [v231,mul_add,mul_neg] using (round_mem (b := m231) hu (add_mem (h229 hu hx) (h230 hu hx)) (by decide +kernel))

def m232 : Model dimension := ⟨-16373193037002164135200903,![-4580274177164647009452, -1394667000750795357323, -822328523047610391182, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -26065, 0, 0, 0, -143791669092075295, 280469600424264849, -289448746275090892, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 430186551520576354, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1603911524355⟩

def v232 (x : Fin dimension → ℝ) : ℝ := v21 x*v231 x

theorem h232 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m232.Mem u ((D : ℝ)*v232 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h231 hu hx) (by decide +kernel)

def m233 : Model dimension := ⟨15586460881172363223701756,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 27345, 2517937553987394, 0, 0, 0, 0, 0, 14252638864383032909, 4955931533054745256, -22452947994464370508, 0, 0, 0, 0, -176845961886944, -49579668061875, -1664863313569902, 0, 89260661595399, 0, 0, 0, -840185929335527, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],31089145567823⟩

def v233 (x : Fin dimension → ℝ) : ℝ := v23 x*v204 x

theorem h233 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m233.Mem u ((D : ℝ)*v233 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h23 hu hx) (h204 hu hx) (by decide +kernel)

def m234 : Model dimension := ⟨-9723260627713110448606033,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -13588, 0, 2875709449232073, 0, 0, 0, 0, -8673342174123990593, -4854607441673393057, 14153895537997952332, 0, 0, 0, -24866367788198, 0, 64732761562254, 827261590059626, 0, 0, -555777653667943, 383465065319313, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],23396137153974⟩

def v234 (x : Fin dimension → ℝ) : ℝ := v24 x*v205 x

theorem h234 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m234.Mem u ((D : ℝ)*v234 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h24 hu hx) (h205 hu hx) (by decide +kernel)

def m235 : Model dimension := ⟨5863200253459252775095723,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13757, 2517937553987394, 2875709449232073, 0, 0, 0, 0, 5579296690259042316, 101324091381352199, -8299052456466418176, 0, 0, 0, -24866367788198, -176845961886944, 15153093500379, -837601723510276, 0, 89260661595399, -555777653667943, 383465065319313, 0, -840185929335527, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],54485282721797⟩

def v235 (x : Fin dimension → ℝ) : ℝ := v233 x+v234 x

theorem h235 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m235.Mem u ((D : ℝ)*v235 x) := by simpa only [v235,mul_add,mul_neg] using (round_mem (b := m235) hu (add_mem (h233 hu hx) (h234 hu hx)) (by decide +kernel))

def m236 : Model dimension := ⟨13446751121160744073534496,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 18100, 0, 0, -2172275020302495, 0, 0, 0, 2740398853172094400, 7833811316305738578, -12409213329794422428, 0, 0, 0, -104602480824957, 50211376316514, 0, -1102024814990219, -854958178271096, 0, 0, 0, 76782867162013, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],32965548906133⟩

def v236 (x : Fin dimension → ℝ) : ℝ := v25 x*v206 x

theorem h236 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m236.Mem u ((D : ℝ)*v236 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h25 hu hx) (h206 hu hx) (by decide +kernel)

def m237 : Model dimension := ⟨19309951374619996848630219,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 31857, 2517937553987394, 2875709449232073, -2172275020302495, 0, 0, 0, 8319695543431136716, 7935135407687090777, -20708265786260840604, 0, 0, 0, -129468848613155, -126634585570430, 15153093500379, -1939626538500495, -854958178271096, 89260661595399, -555777653667943, 383465065319313, 76782867162013, -840185929335527, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],87450831627930⟩

def v237 (x : Fin dimension → ℝ) : ℝ := v235 x+v236 x

theorem h237 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m237.Mem u ((D : ℝ)*v237 x) := by simpa only [v237,mul_add,mul_neg] using (round_mem (b := m237) hu (add_mem (h235 hu hx) (h236 hu hx)) (by decide +kernel))

def m238 : Model dimension := ⟨-32188081762975474947539305,![1822065932523458439776, 2277648319711220838205, -931357992632077965182, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -50123, -156138231479888846, 312338925327767409, -321542858209361889, 0, 0, 0, 8319695543431136716, 7935135407687090777, -20708265786260840604, 0, 0, 0, -129468848613155, -126634585570430, 15153093500379, -1939626538500495, -854958178271096, 89260661595399, -555777653667943, 383465065319313, 76782867162013, -840185929335527, 0, 0, 0, 0, 0, 0, 0, 0, 0, 422772952150640971, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],89220547908219⟩

def v238 (x : Fin dimension → ℝ) : ℝ := v224 x+v237 x

theorem h238 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m238.Mem u ((D : ℝ)*v238 x) := by simpa only [v238,mul_add,mul_neg] using (round_mem (b := m238) hu (add_mem (h224 hu hx) (h237 hu hx)) (by decide +kernel))

def m239 : Model dimension := ⟨16282389448456578913506021,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 28566, 0, 0, 0, 2282031929563098, 0, 0, 14889012870036287629, 5177211678538165274, -23455462166746390354, 0, 0, 0, 0, -184742055671432, -51793378257139, -1739198722317908, 0, 93246110557322, 0, 0, 0, -877699858540657, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],32476331005902⟩

def v239 (x : Fin dimension → ℝ) : ℝ := v26 x*v204 x

theorem h239 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m239.Mem u ((D : ℝ)*v239 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h26 hu hx) (h204 hu hx) (by decide +kernel)

def m240 : Model dimension := ⟨18595942190406523784885752,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 25987, 0, 0, 0, 0, 2606284168128641, 0, 16587950878116014709, 9284539703190949473, -27069625434443179031, 0, 0, 0, 47557455835006, 0, -123802779533245, -1582155338019649, 0, 0, 1062936551229694, -733385071093747, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],44737370088314⟩

def v240 (x : Fin dimension → ℝ) : ℝ := v27 x*v205 x

theorem h240 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m240.Mem u ((D : ℝ)*v240 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h27 hu hx) (h205 hu hx) (by decide +kernel)

def m241 : Model dimension := ⟨34878331638863102698391773,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 54553, 0, 0, 0, 2282031929563098, 2606284168128641, 0, 31476963748152302338, 14461751381729114747, -50525087601189569385, 0, 0, 0, 47557455835006, -184742055671432, -175596157790384, -3321354060337557, 0, 93246110557322, 1062936551229694, -733385071093747, 0, -877699858540657, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],77213701094216⟩

def v241 (x : Fin dimension → ℝ) : ℝ := v239 x+v240 x

theorem h241 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m241.Mem u ((D : ℝ)*v241 x) := by simpa only [v241,mul_add,mul_neg] using (round_mem (b := m241) hu (add_mem (h239 hu hx) (h240 hu hx)) (by decide +kernel))

def m242 : Model dimension := ⟨-6744438226899367745354557,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -9079, 0, 0, 0, 0, 0, -1968754526208332, -1374491921189780139, -3929176351071522578, 6224044157068489804, 0, 0, 0, 52465087213085, -25184338045895, 0, 552738592559758, 428818274985228, 0, 0, 0, -38511704410404, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],16535913807006⟩

def v242 (x : Fin dimension → ℝ) : ℝ := v28 x*v206 x

theorem h242 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m242.Mem u ((D : ℝ)*v242 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h28 hu hx) (h206 hu hx) (by decide +kernel)

def m243 : Model dimension := ⟨28133893411963734953037216,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 45474, 0, 0, 0, 2282031929563098, 2606284168128641, -1968754526208332, 30102471826962522199, 10532575030657592169, -44301043444121079581, 0, 0, 0, 100022543048091, -209926393717327, -175596157790384, -2768615467777799, 428818274985228, 93246110557322, 1062936551229694, -733385071093747, -38511704410404, -877699858540657, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],93749614901222⟩

def v243 (x : Fin dimension → ℝ) : ℝ := v241 x+v242 x

theorem h243 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m243.Mem u ((D : ℝ)*v243 x) := by simpa only [v243,mul_add,mul_neg] using (round_mem (b := m243) hu (add_mem (h241 hu hx) (h242 hu hx)) (by decide +kernel))

def m244 : Model dimension := ⟨11760700374961570817836313,![-4580274177164647009452, -1394667000750795357323, -822328523047610391182, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 19409, 0, 0, 0, -141509637162512197, 283075884592393490, -291417500801299224, 30102471826962522199, 10532575030657592169, -44301043444121079581, 0, 0, 0, 100022543048091, -209926393717327, -175596157790384, -2768615467777799, 428818274985228, 93246110557322, 1062936551229694, -733385071093747, -38511704410404, -877699858540657, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 430186551520576354, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],95353526425577⟩

def v244 (x : Fin dimension → ℝ) : ℝ := v232 x+v243 x

theorem h244 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m244.Mem u ((D : ℝ)*v244 x) := by simpa only [v244,mul_add,mul_neg] using (round_mem (b := m244) hu (add_mem (h232 hu hx) (h243 hu hx)) (by decide +kernel))

def m245 : Model dimension := ⟨-126960382156994002209385,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -213031911090567971, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10483337272514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],17590413⟩

def v245 (x : Fin dimension → ℝ) : ℝ := v82 x*v72 x

theorem h245 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m245.Mem u ((D : ℝ)*v245 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h82 hu hx) (h72 hu hx) (by decide +kernel)

def m246 : Model dimension := ⟨-1619431217964587394083636,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 286150088876531959, 0, 0, 0, 0, 0, 0, -26713219228979, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4720171⟩

def v246 (x : Fin dimension → ℝ) : ℝ := v78 x*v71 x

theorem h246 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m246.Mem u ((D : ℝ)*v246 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h78 hu hx) (h71 hu hx) (by decide +kernel)

def m247 : Model dimension := ⟨1619431217964587394083636,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -286150088876531959, 0, 0, 0, 0, 0, 0, 26713219228979, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4720171⟩

def v247 (x : Fin dimension → ℝ) : ℝ := -(v246 x)

theorem h247 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m247.Mem u ((D : ℝ)*v247 x) := by simpa only [v247,mul_add,mul_neg] using (round_mem (b := m247) hu (neg_mem (h246 hu hx)) (by decide +kernel))

def m248 : Model dimension := ⟨1492470835807593391874251,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -286150088876531959, -213031911090567971, 0, 0, 0, 0, 0, 26713219228979, 0, 0, 0, 10483337272514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],22310584⟩

def v248 (x : Fin dimension → ℝ) : ℝ := v245 x+v247 x

theorem h248 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m248.Mem u ((D : ℝ)*v248 x) := by simpa only [v248,mul_add,mul_neg] using (round_mem (b := m248) hu (add_mem (h245 hu hx) (h247 hu hx)) (by decide +kernel))

def m249 : Model dimension := ⟨103245414045083947345881,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 169670226720509964, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11115350027059, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],18266613⟩

def v249 (x : Fin dimension → ℝ) : ℝ := v80 x*v70 x

theorem h249 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m249.Mem u ((D : ℝ)*v249 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h80 hu hx) (h70 hu hx) (by decide +kernel)

def m250 : Model dimension := ⟨303476018181392838351780,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 509214567764883025, 0, 0, 0, 0, 0, 0, 12695823358512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],21302832⟩

def v250 (x : Fin dimension → ℝ) : ℝ := v79 x*v72 x

theorem h250 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m250.Mem u ((D : ℝ)*v250 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h79 hu hx) (h72 hu hx) (by decide +kernel)

def m251 : Model dimension := ⟨-303476018181392838351780,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -509214567764883025, 0, 0, 0, 0, 0, 0, -12695823358512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],21302832⟩

def v251 (x : Fin dimension → ℝ) : ℝ := -(v250 x)

theorem h251 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m251.Mem u ((D : ℝ)*v251 x) := by simpa only [v251,mul_add,mul_neg] using (round_mem (b := m251) hu (neg_mem (h250 hu hx)) (by decide +kernel))

def m252 : Model dimension := ⟨-200230604136308891005899,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 169670226720509964, 0, -509214567764883025, 0, 0, 0, 0, 0, 0, -12695823358512, 11115350027059, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],39569445⟩

def v252 (x : Fin dimension → ℝ) : ℝ := v249 x+v251 x

theorem h252 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m252.Mem u ((D : ℝ)*v252 x) := by simpa only [v252,mul_add,mul_neg] using (round_mem (b := m252) hu (add_mem (h249 hu hx) (h251 hu hx)) (by decide +kernel))

def m253 : Model dimension := ⟨459800548660051488138782,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -81245789512394725, 0, 0, 0, 0, 0, 0, 0, 0, 0, -22978964382157, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4060336⟩

def v253 (x : Fin dimension → ℝ) : ℝ := v81 x*v71 x

theorem h253 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m253.Mem u ((D : ℝ)*v253 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h81 hu hx) (h71 hu hx) (by decide +kernel)

def m254 : Model dimension := ⟨-237227354615407236335235,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -389851882664027090, 0, 0, 0, 0, 0, 0, 13536505793764, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],22245464⟩

def v254 (x : Fin dimension → ℝ) : ℝ := v77 x*v70 x

theorem h254 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m254.Mem u ((D : ℝ)*v254 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h77 hu hx) (h70 hu hx) (by decide +kernel)

def m255 : Model dimension := ⟨237227354615407236335235,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 389851882664027090, 0, 0, 0, 0, 0, 0, -13536505793764, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],22245464⟩

def v255 (x : Fin dimension → ℝ) : ℝ := -(v254 x)

theorem h255 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m255.Mem u ((D : ℝ)*v255 x) := by simpa only [v255,mul_add,mul_neg] using (round_mem (b := m255) hu (neg_mem (h254 hu hx)) (by decide +kernel))

def m256 : Model dimension := ⟨697027903275458724474017,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 389851882664027090, -81245789512394725, 0, 0, 0, 0, 0, -13536505793764, 0, 0, 0, -22978964382157, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],26305800⟩

def v256 (x : Fin dimension → ℝ) : ℝ := v253 x+v255 x

theorem h256 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m256.Mem u ((D : ℝ)*v256 x) := by simpa only [v256,mul_add,mul_neg] using (round_mem (b := m256) hu (add_mem (h253 hu hx) (h255 hu hx)) (by decide +kernel))

def m257 : Model dimension := ⟨4420834579348867642021990,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7038, 0, 0, 0, 0, 0, 0, 3668357077930766350, 2514584085011146569, -4825116264580200138, 0, -847602631447472117, -631019927799358909, 0, 0, 0, -428504024990308, 0, 79126988923234, 0, 0, 0, 31052600030358, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3683380953937⟩

def v257 (x : Fin dimension → ℝ) : ℝ := v162 x*v248 x

theorem h257 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m257.Mem u ((D : ℝ)*v257 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h162 hu hx) (h248 hu hx) (by decide +kernel)

def m258 : Model dimension := ⟨-593101290405265487594141,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -944, 0, 0, 0, 0, 0, 0, -492148547414882105, -337357808550330201, 647339915464435919, 502578668457607386, 0, -1508339939028059290, 0, 0, 0, 57488305794748, 0, 0, -37606185373964, 32924679385510, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5007899812088⟩

def v258 (x : Fin dimension → ℝ) : ℝ := v162 x*v252 x

theorem h258 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m258.Mem u ((D : ℝ)*v258 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h162 hu hx) (h252 hu hx) (by decide +kernel)

def m259 : Model dimension := ⟨2064660148554112201356885,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3287, 0, 0, 0, 0, 0, 0, 1713230959794384597, 1174384939613732440, -2253471620529698096, 1154776791851211082, -240657430005016363, 0, 0, 0, 0, -200124019121935, -40096363333121, 0, 0, 0, -68065785877348, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3475668668991⟩

def v259 (x : Fin dimension → ℝ) : ℝ := v162 x*v256 x

theorem h259 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m259.Mem u ((D : ℝ)*v259 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h162 hu hx) (h256 hu hx) (by decide +kernel)

def m260 : Model dimension := ⟨-8264158947730112491213339,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -13154, 0, 0, 0, 0, 0, 0, 0, 2842340194659065914, 2188136019568111508, 2003612085906027314, 1401770122674442851, -2601183190066402206, 0, 0, 0, 801030961168333, 0, -26047832907467, 0, 0, 0, 551997350984370, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3657974074449⟩

def v260 (x : Fin dimension → ℝ) : ℝ := v169 x*v173 x

theorem h260 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m260.Mem u ((D : ℝ)*v260 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h169 hu hx) (h173 hu hx) (by decide +kernel)

def m261 : Model dimension := ⟨-11795141701433098775194624,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -18774, 0, 0, 0, 0, 0, 0, -1720110745501990122, 0, 5230346626057565848, 2859684647577682607, 2000696905076065647, -3712576744018957966, 0, 0, 0, 1143283152462933, 0, 0, -668495220585792, 450480496330430, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5054461495949⟩

def v261 (x : Fin dimension → ℝ) : ℝ := v169 x*v177 x

theorem h261 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m261.Mem u ((D : ℝ)*v261 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h169 hu hx) (h177 hu hx) (by decide +kernel)

def m262 : Model dimension := ⟨9165951197153880516086009,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 14589, 0, 0, 0, 0, 0, 0, -3952304570378182872, 807017653164281937, 0, -2222247988403779153, -1554732503976272055, 2885026573884372711, 0, 0, 0, -888440159962662, -548604572389514, 0, 0, 0, 22406592761524, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3460964057844⟩

def v262 (x : Fin dimension → ℝ) : ℝ := v169 x*v181 x

theorem h262 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m262.Mem u ((D : ℝ)*v262 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h169 hu hx) (h181 hu hx) (by decide +kernel)

def m263 : Model dimension := ⟨-3843324368381244849191349,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -6116, 0, 0, 0, 0, 0, 0, 3668357077930766350, 5356924279670212483, -2636980245012088630, 2003612085906027314, 554167491226970734, -3232203117865761115, 0, 0, 0, 372526936178025, 0, 53079156015767, 0, 0, 0, 583049951014728, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],7341355028386⟩

def v263 (x : Fin dimension → ℝ) : ℝ := v257 x+v260 x

theorem h263 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m263.Mem u ((D : ℝ)*v263 x) := by simpa only [v263,mul_add,mul_neg] using (round_mem (b := m263) hu (add_mem (h257 hu hx) (h260 hu hx)) (by decide +kernel))

def m264 : Model dimension := ⟨-12388242991838364262788765,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -19718, 0, 0, 0, 0, 0, 0, -2212259292916872227, -337357808550330201, 5877686541522001767, 3362263316035289993, 2000696905076065647, -5220916683047017256, 0, 0, 0, 1200771458257681, 0, 0, -706101405959756, 483405175715940, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10062361308037⟩

def v264 (x : Fin dimension → ℝ) : ℝ := v258 x+v261 x

theorem h264 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m264.Mem u ((D : ℝ)*v264 x) := by simpa only [v264,mul_add,mul_neg] using (round_mem (b := m264) hu (add_mem (h258 hu hx) (h261 hu hx)) (by decide +kernel))

def m265 : Model dimension := ⟨11230611345707992717442894,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 17876, 0, 0, 0, 0, 0, 0, -2239073610583798275, 1981402592778014377, -2253471620529698096, -1067471196552568071, -1795389933981288418, 2885026573884372711, 0, 0, 0, -1088564179084597, -588700935722635, 0, 0, 0, -45659193115824, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],6936632726835⟩

def v265 (x : Fin dimension → ℝ) : ℝ := v259 x+v262 x

theorem h265 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m265.Mem u ((D : ℝ)*v265 x) := by simpa only [v265,mul_add,mul_neg] using (round_mem (b := m265) hu (add_mem (h259 hu hx) (h262 hu hx)) (by decide +kernel))

def m266 : Model dimension := ⟨-8100833523205467305797707,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -25791, 0, 0, 0, 0, 0, 0, -6721977368437635579, -4607778618981377161, 8841648084292787451, 1964014493872394678, 1374066795352229285, -2549775738749089983, 0, 0, 0, 1570400207546889, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14666054823795⟩

def v266 (x : Fin dimension → ℝ) : ℝ := v162 x*v169 x

theorem h266 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m266.Mem u ((D : ℝ)*v266 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h162 hu hx) (h169 hu hx) (by decide +kernel)

def m267 : Model dimension := ⟨-1877320676441276749076014,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -5977, 0, 0, 0, 0, 0, 0, -1557778846360600958, -1067825681036201651, 2049000107817578207, 455148844574456954, 318431924114572021, -590895578946288640, 0, 208832709503874, 58547316021178, 363931041351517, 0, -53309883818099, 0, 0, 0, -111841405178524, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3400163709440⟩

def v267 (x : Fin dimension → ℝ) : ℝ := v266 x*v192 x

theorem h267 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m267.Mem u ((D : ℝ)*v267 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h266 hu hx) (h192 hu hx) (by decide +kernel)

def m268 : Model dimension := ⟨2569401182594719686667539,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8180, 0, 0, 0, 0, 0, 0, 2132059194941257919, 1461483166989053030, -2804370806879500834, -622940978694755819, -435822911164472185, 808731197811466124, -53759022671041, 0, 139946856172373, -498095429175212, 0, 0, 135445296416943, -71941357962260, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4653031247410⟩

def v268 (x : Fin dimension → ℝ) : ℝ := v266 x*v196 x

theorem h268 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m268.Mem u ((D : ℝ)*v268 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h266 hu hx) (h196 hu hx) (by decide +kernel)

def m269 : Model dimension := ⟨-2452990370003491752792901,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -7810, 0, 0, 0, 0, 0, 0, -2035462857609043157, -1395268344558797889, 2677314321248757770, 594717645562714642, 416077260085065301, -772090342913891460, -123522297362196, 59293283557131, 0, 475528422492469, 87611690724690, 0, 0, 0, 45857667358343, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4442003885157⟩

def v269 (x : Fin dimension → ℝ) : ℝ := v266 x*v200 x

theorem h269 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m269.Mem u ((D : ℝ)*v269 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h266 hu hx) (h200 hu hx) (by decide +kernel)

def m270 : Model dimension := ⟨-5720645044822521598267363,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -12093, 0, 0, 0, 0, 0, 0, 2110578231570165392, 4289098598634010832, -587980137194510423, 2458760930480484268, 872599415341542755, -3823098696812049755, 0, 208832709503874, 58547316021178, 736457977529542, 0, -230727802332, 0, 0, 0, 471208545836204, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10741518737826⟩

def v270 (x : Fin dimension → ℝ) : ℝ := v263 x+v267 x

theorem h270 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m270.Mem u ((D : ℝ)*v270 x) := by simpa only [v270,mul_add,mul_neg] using (round_mem (b := m270) hu (add_mem (h263 hu hx) (h267 hu hx)) (by decide +kernel))

def m271 : Model dimension := ⟨-9818841809243644576121226,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11538, 0, 0, 0, 0, 0, 0, -80200097975614308, 1124125358438722829, 3073315734642500933, 2739322337340534174, 1564873993911593462, -4412185485235551132, -53759022671041, 0, 139946856172373, 702676029082469, 0, 0, -570656109542813, 411463817753680, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14715392555447⟩

def v271 (x : Fin dimension → ℝ) : ℝ := v264 x+v268 x

theorem h271 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m271.Mem u ((D : ℝ)*v271 x) := by simpa only [v271,mul_add,mul_neg] using (round_mem (b := m271) hu (add_mem (h264 hu hx) (h268 hu hx)) (by decide +kernel))

def m272 : Model dimension := ⟨8777620975704500964649993,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10066, 0, 0, 0, 0, 0, 0, -4274536468192841432, 586134248219216488, 423842700719059674, -472753550989853429, -1379312673896223117, 2112936230970481251, -123522297362196, 59293283557131, 0, -613035756592128, -501089244997945, 0, 0, 0, 198474242519, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11378636611992⟩

def v272 (x : Fin dimension → ℝ) : ℝ := v265 x+v269 x

theorem h272 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m272.Mem u ((D : ℝ)*v272 x) := by simpa only [v272,mul_add,mul_neg] using (round_mem (b := m272) hu (add_mem (h265 hu hx) (h269 hu hx)) (by decide +kernel))

def m273 : Model dimension := ⟨-385929494682758534470483485,![0, 0, 0, -908030528037379016916, 386361901272613694934, -286389082290323421613, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -617351, 0, 0, 0, 0, 0, 0, 2110578231570165392, 4289098598634010832, -587980137194510423, 2458760930480484268, 872599415341542755, -3823098696812049755, 0, 208832709503874, 58547316021178, 736457977529542, 0, -230727802332, 0, 0, 0, 471208545836204, 0, 0, 0, 67696773540526673, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10741518737837⟩

def v273 (x : Fin dimension → ℝ) : ℝ := v128 x+v270 x

theorem h273 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m273.Mem u ((D : ℝ)*v273 x) := by simpa only [v273,mul_add,mul_neg] using (round_mem (b := m273) hu (add_mem (h128 hu hx) (h270 hu hx)) (by decide +kernel))

def m274 : Model dimension := ⟨749913509145040553126827858,![0, 0, 0, -233126465117215559959, -915121110179194024825, -138787333224653894475, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1197888, 0, 0, 0, 0, 0, 0, -80200097975614308, 1124125358438722829, 3073315734642500933, 2739322337340534174, 1564873993911593462, -4412185485235551132, -53759022671041, 0, 139946856172373, 702676029082469, 0, 0, -570656109542813, 411463817753680, 0, 0, 0, 0, 0, 0, 67696773540526673, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14715392555457⟩

def v274 (x : Fin dimension → ℝ) : ℝ := v129 x+v271 x

theorem h274 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m274.Mem u ((D : ℝ)*v274 x) := by simpa only [v274,mul_add,mul_neg] using (round_mem (b := m274) hu (add_mem (h129 hu hx) (h271 hu hx)) (by decide +kernel))

def m275 : Model dimension := ⟨-803933572126288925663282737,![0, 0, 0, -1567725889073110452411, -87699930590013928280, 186515405564177163939, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1283697, 0, 0, 0, 0, 0, 0, -4274536468192841432, 586134248219216488, 423842700719059674, -472753550989853429, -1379312673896223117, 2112936230970481251, -123522297362196, 59293283557131, 0, -613035756592128, -501089244997945, 0, 0, 0, 198474242519, 0, 0, 0, 0, 0, 0, 67696773540526673, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11378636612004⟩

def v275 (x : Fin dimension → ℝ) : ℝ := v130 x+v272 x

theorem h275 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m275.Mem u ((D : ℝ)*v275 x) := by simpa only [v275,mul_add,mul_neg] using (round_mem (b := m275) hu (add_mem (h130 hu hx) (h272 hu hx)) (by decide +kernel))

def m276 : Model dimension := ⟨385929494682758534470483485,![0, 0, 0, 908030528037379016916, -386361901272613694934, 286389082290323421613, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 617351, 0, 0, 0, 0, 0, 0, -2110578231570165392, -4289098598634010832, 587980137194510423, -2458760930480484268, -872599415341542755, 3823098696812049755, 0, -208832709503874, -58547316021178, -736457977529542, 0, 230727802332, 0, 0, 0, -471208545836204, 0, 0, 0, -67696773540526673, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],10741518737837⟩

def v276 (x : Fin dimension → ℝ) : ℝ := -(v273 x)

theorem h276 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m276.Mem u ((D : ℝ)*v276 x) := by simpa only [v276,mul_add,mul_neg] using (round_mem (b := m276) hu (neg_mem (h273 hu hx)) (by decide +kernel))

def m277 : Model dimension := ⟨-749913509145040553126827858,![0, 0, 0, 233126465117215559959, 915121110179194024825, 138787333224653894475, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1197888, 0, 0, 0, 0, 0, 0, 80200097975614308, -1124125358438722829, -3073315734642500933, -2739322337340534174, -1564873993911593462, 4412185485235551132, 53759022671041, 0, -139946856172373, -702676029082469, 0, 0, 570656109542813, -411463817753680, 0, 0, 0, 0, 0, 0, -67696773540526673, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14715392555457⟩

def v277 (x : Fin dimension → ℝ) : ℝ := -(v274 x)

theorem h277 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m277.Mem u ((D : ℝ)*v277 x) := by simpa only [v277,mul_add,mul_neg] using (round_mem (b := m277) hu (neg_mem (h274 hu hx)) (by decide +kernel))

def m278 : Model dimension := ⟨-363984014462282018656344373,![0, 0, 0, 1141156993154594576875, 528759208906580329891, 425176415514977316088, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -580537, 0, 0, 0, 0, 0, 0, -2030378133594551084, -5413223957072733661, -2485335597447990510, -5198083267821018442, -2437473409253136217, 8235284182047600887, 53759022671041, -208832709503874, -198494172193551, -1439134006612011, 0, 230727802332, 570656109542813, -411463817753680, 0, -471208545836204, 0, 0, 0, -67696773540526673, -67696773540526673, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],25456911293294⟩

def v278 (x : Fin dimension → ℝ) : ℝ := v276 x+v277 x

theorem h278 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m278.Mem u ((D : ℝ)*v278 x) := by simpa only [v278,mul_add,mul_neg] using (round_mem (b := m278) hu (add_mem (h276 hu hx) (h277 hu hx)) (by decide +kernel))

def m279 : Model dimension := ⟨-1167917586588570944319627110,![0, 0, 0, -426568895918515875536, 441059278316566401611, 611691821079154480027, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1864234, 0, 0, 0, 0, 0, 0, -6304914601787392516, -4827089708853517173, -2061492896728930836, -5670836818810871871, -3816786083149359334, 10348220413018082138, -69763274691155, -149539425946743, -198494172193551, -2052169763204139, -501089244997945, 230727802332, 570656109542813, -411463817753680, 198474242519, -471208545836204, 0, 0, 0, -67696773540526673, -67696773540526673, 67696773540526673, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],36835547905298⟩

def v279 (x : Fin dimension → ℝ) : ℝ := v278 x+v275 x

theorem h279 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m279.Mem u ((D : ℝ)*v279 x) := by simpa only [v279,mul_add,mul_neg] using (round_mem (b := m279) hu (add_mem (h278 hu hx) (h275 hu hx)) (by decide +kernel))

def m280 : Model dimension := ⟨1167917586588570944319627110,![0, 0, 0, 426568895918515875536, -441059278316566401611, -611691821079154480027, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1864234, 0, 0, 0, 0, 0, 0, 6304914601787392516, 4827089708853517173, 2061492896728930836, 5670836818810871871, 3816786083149359334, -10348220413018082138, 69763274691155, 149539425946743, 198494172193551, 2052169763204139, 501089244997945, -230727802332, -570656109542813, 411463817753680, -198474242519, 471208545836204, 0, 0, 0, 67696773540526673, 67696773540526673, -67696773540526673, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],36835547905298⟩

def v280 (x : Fin dimension → ℝ) : ℝ := -(v279 x)

theorem h280 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m280.Mem u ((D : ℝ)*v280 x) := by simpa only [v280,mul_add,mul_neg] using (round_mem (b := m280) hu (neg_mem (h279 hu hx)) (by decide +kernel))

def m281 : Model dimension := ⟨3669121310024975708098113390,![0, 0, 0, 1340105709667518611800, -1385628588556940995601, -1921686531363233946002, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11697576, 0, 0, 0, 0, 0, 0, 19807473394486288998, 15164749567553103476, 6476370939791151419, 17815459289682748479, 11990787119145789010, -32509893227265542831, 219167791260099, 469791961976323, 623587833143647, 6447081452001229, 1574218290878400, -724852768785, -1792769041465834, 1292651707072971, -623525222224, 1480345305907748, 0, 0, 0, 212675686426650493, 212675686426650493, -212675686426650493, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],115722286690253⟩

def v281 (x : Fin dimension → ℝ) : ℝ := v280 x*v21 x

theorem h281 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m281.Mem u ((D : ℝ)*v281 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h280 hu hx) (h21 hu hx) (by decide +kernel)

def m282 : Model dimension := ⟨1821345435960771979319745177,![0, 0, 0, 665226143201924253789, -687823621096837476750, -953921851447830208985, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5806656, 0, 0, 0, 0, 0, 0, 9832395338467686428, 7527755306668485315, 3214859269043163860, 8843563001896968181, 5952205868299496380, -16137854447949297727, 108794510345167, 233203912734847, 309547915658618, -173339615190512706, 781439221282608, -359815653563, -889927433711190, 641670058858923, -309516835707, 734840834832653, 0, 0, 0, 105571840798680883, 105571840798680883, -105571840798680883, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],57672993809889⟩

def v282 (x : Fin dimension → ℝ) : ℝ := v281 x*v161 x

theorem h282 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m282.Mem u ((D : ℝ)*v282 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h281 hu hx) (h161 hu hx) (by decide +kernel)

def m283 : Model dimension := ⟨70032688604939135199216339,![0, 0, 0, 162021552097000320026, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -13052866184341270, -3351174282411595, -22535934213608728, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],90088147223⟩

def v283 (x : Fin dimension → ℝ) : ℝ := v37 x*v3 x

theorem h283 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m283.Mem u ((D : ℝ)*v283 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h37 hu hx) (h3 hu hx) (by decide +kernel)

def m284 : Model dimension := ⟨-155423180224782622695381207,![0, 0, 0, 0, 200493957734607125666, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -9960616547114591, 23592311878166115, 2260951136585523, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],46199456884⟩

def v284 (x : Fin dimension → ℝ) : ℝ := v44 x*v4 x

theorem h284 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m284.Mem u ((D : ℝ)*v284 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h44 hu hx) (h4 hu hx) (by decide +kernel)

def m285 : Model dimension := ⟨-85390491619843487496164868,![0, 0, 0, 162021552097000320026, 200493957734607125666, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -23013482731455861, 20241137595754520, -20274983077023205, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],136287604107⟩

def v285 (x : Fin dimension → ℝ) : ℝ := v283 x+v284 x

theorem h285 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m285.Mem u ((D : ℝ)*v285 x) := by simpa only [v285,mul_add,mul_neg] using (round_mem (b := m285) hu (add_mem (h283 hu hx) (h284 hu hx)) (by decide +kernel))

def m286 : Model dimension := ⟨88998137145899267490595221,![0, 0, 0, 0, 0, -81747821962597519020, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10369041397378015, 5024952739571482, -6753001706898725, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],20342770602⟩

def v286 (x : Fin dimension → ℝ) : ℝ := v51 x*v5 x

theorem h286 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m286.Mem u ((D : ℝ)*v286 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h51 hu hx) (h5 hu hx) (by decide +kernel)

def m287 : Model dimension := ⟨3607645526055779994430353,![0, 0, 0, 162021552097000320026, 200493957734607125666, -81747821962597519020, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -12644441334077846, 25266090335326002, -27027984783921930, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],156630374709⟩

def v287 (x : Fin dimension → ℝ) : ℝ := v285 x+v286 x

theorem h287 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m287.Mem u ((D : ℝ)*v287 x) := by simpa only [v287,mul_add,mul_neg] using (round_mem (b := m287) hu (add_mem (h285 hu hx) (h286 hu hx)) (by decide +kernel))

def m288 : Model dimension := scale D (seed 55)

def v288 (x : Fin dimension → ℝ) : ℝ := x 55

theorem h288 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m288.Mem u ((D : ℝ)*v288 x) := by exact scale_mem D (hx 55)

def m289 : Model dimension := ⟨3607645526055779994430353,![0, 0, 0, 162021552097000320026, 200493957734607125666, -81747821962597519020, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -12644441334077846, 25266090335326002, -27027984783921930, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 35484867279667612, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],156630374709⟩

def v289 (x : Fin dimension → ℝ) : ℝ := v287 x+v288 x

theorem h289 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m289.Mem u ((D : ℝ)*v289 x) := by simpa only [v289,mul_add,mul_neg] using (round_mem (b := m289) hu (add_mem (h287 hu hx) (h288 hu hx)) (by decide +kernel))

def m290 : Model dimension := ⟨11333752681412923436732986,![0, 0, 0, 509005717791152164645, 629870344708184250459, -256818356924662719202, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 18042, -39723684003886086, 79375763782396243, -84910918438505850, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 111478998359412601, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],492068834520⟩

def v290 (x : Fin dimension → ℝ) : ℝ := v21 x*v289 x

theorem h290 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m290.Mem u ((D : ℝ)*v290 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h289 hu hx) (by decide +kernel)

def m291 : Model dimension := ⟨-176046821055684144186593700,![0, 0, 0, -407286650810849743840, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11829942866458465, -3037202690703587, -20424542044955742, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],81647786775⟩

def v291 (x : Fin dimension → ℝ) : ℝ := v56 x*v3 x

theorem h291 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m291.Mem u ((D : ℝ)*v291 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h56 hu hx) (h3 hu hx) (by decide +kernel)

def m292 : Model dimension := ⟨95169907810320337068241919,![0, 0, 0, 0, -122767990247868505920, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -9027406165277729, 21381947663049685, 2049122575220162, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],41871028795⟩

def v292 (x : Fin dimension → ℝ) : ℝ := v61 x*v4 x

theorem h292 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m292.Mem u ((D : ℝ)*v292 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h61 hu hx) (h4 hu hx) (by decide +kernel)

def m293 : Model dimension := ⟨-80876913245363807118351781,![0, 0, 0, -407286650810849743840, -122767990247868505920, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -20857349031736194, 18344744972346098, -18375419469735580, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],123518815570⟩

def v293 (x : Fin dimension → ℝ) : ℝ := v291 x+v292 x

theorem h293 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m293.Mem u ((D : ℝ)*v293 x) := by simpa only [v293,mul_add,mul_neg] using (round_mem (b := m293) hu (add_mem (h291 hu hx) (h292 hu hx)) (by decide +kernel))

def m294 : Model dimension := ⟨78579565808361694076984432,![0, 0, 0, 0, 0, -72178009131465847451, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9397565682400022, 4554164807657198, -6120312829495274, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],18436855996⟩

def v294 (x : Fin dimension → ℝ) : ℝ := v66 x*v5 x

theorem h294 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m294.Mem u ((D : ℝ)*v294 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h66 hu hx) (h5 hu hx) (by decide +kernel)

def m295 : Model dimension := ⟨-2297347437002113041367349,![0, 0, 0, -407286650810849743840, -122767990247868505920, -72178009131465847451, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11459783349336172, 22898909780003296, -24495732299230854, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],141955671566⟩

def v295 (x : Fin dimension → ℝ) : ℝ := v293 x+v294 x

theorem h295 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m295.Mem u ((D : ℝ)*v295 x) := by simpa only [v295,mul_add,mul_neg] using (round_mem (b := m295) hu (add_mem (h293 hu hx) (h294 hu hx)) (by decide +kernel))

def m296 : Model dimension := scale D (seed 56)

def v296 (x : Fin dimension → ℝ) : ℝ := x 56

theorem h296 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m296.Mem u ((D : ℝ)*v296 x) := by exact scale_mem D (hx 56)

def m297 : Model dimension := ⟨-2297347437002113041367349,![0, 0, 0, -407286650810849743840, -122767990247868505920, -72178009131465847451, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11459783349336172, 22898909780003296, -24495732299230854, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 36107117564054415, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],141955671566⟩

def v297 (x : Fin dimension → ℝ) : ℝ := v295 x+v296 x

theorem h297 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m297.Mem u ((D : ℝ)*v297 x) := by simpa only [v297,mul_add,mul_neg] using (round_mem (b := m297) hu (add_mem (h295 hu hx) (h296 hu hx)) (by decide +kernel))

def m298 : Model dimension := ⟨-7217329830829178660983893,![0, 0, 0, -1279528750092556960700, -385687016258687077656, -226753903238150119224, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11489, 0, 0, 0, -36001971182005153, 71939046740073823, -76955612635565866, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 113433855281536341, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],445966894933⟩

def v298 (x : Fin dimension → ℝ) : ℝ := v21 x*v297 x

theorem h298 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m298.Mem u ((D : ℝ)*v298 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h297 hu hx) (by decide +kernel)

def m299 : Model dimension := ⟨-3699771115238482928335179,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -7821, -597684920472857, 0, 0, 0, 0, 0, 1364995785690575591, 2773932481617251194, -380270390992891922, 1590179533705156460, 564345119607886260, -2472551612334817139, 0, 135060508122016, 37864902819996, 476296979012318, 0, -149220944817, 0, 0, 0, 304749508749219, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],6948449670663⟩

def v299 (x : Fin dimension → ℝ) : ℝ := v23 x*v270 x

theorem h299 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m299.Mem u ((D : ℝ)*v299 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h23 hu hx) (h270 hu hx) (by decide +kernel)

def m300 : Model dimension := ⟨3468602102654292161347754,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4076, 0, -1025858734445465, 0, 0, 0, 0, 28331470643453079, -397108300314690462, -1085678904539012884, -967692463504426955, -552807075531130458, 1558647766071676094, 18990901645637, 0, -49437598548779, -248227194134617, 0, 0, 201589863642502, -145353626339410, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5199714439371⟩

def v300 (x : Fin dimension → ℝ) : ℝ := v24 x*v271 x

theorem h300 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m300.Mem u ((D : ℝ)*v300 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h24 hu hx) (h271 hu hx) (by decide +kernel)

def m301 : Model dimension := ⟨-231169012584190766987425,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -3745, -597684920472857, -1025858734445465, 0, 0, 0, 0, 1393327256334028670, 2376824181302560732, -1465949295531904806, 622487070200729505, 11538044076755802, -913903846263141045, 18990901645637, 135060508122016, -11572695728783, 228069784877701, 0, -149220944817, 201589863642502, -145353626339410, 0, 304749508749219, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],12148164110034⟩

def v301 (x : Fin dimension → ℝ) : ℝ := v299 x+v300 x

theorem h301 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m301.Mem u ((D : ℝ)*v301 x) := by simpa only [v301,mul_add,mul_neg] using (round_mem (b := m301) hu (add_mem (h299 hu hx) (h300 hu hx)) (by decide +kernel))

def m302 : Model dimension := ⟨-5676840337404723342449214,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -6510, 0, 0, 917073451280281, 0, 0, 0, 2764514566476486671, -379076580389503657, -274116112647869354, 305748725689892340, 892056953329451708, -1366520798692200994, 79886835188658, -38347350012716, 0, 396474867270548, 324074558074171, 0, 0, 0, -128361271122, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],7359988220945⟩

def v302 (x : Fin dimension → ℝ) : ℝ := v25 x*v272 x

theorem h302 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m302.Mem u ((D : ℝ)*v302 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h25 hu hx) (h272 hu hx) (by decide +kernel)

def m303 : Model dimension := ⟨-5908009349988914109436639,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -10255, -597684920472857, -1025858734445465, 917073451280281, 0, 0, 0, 4157841822810515341, 1997747600913057075, -1740065408179774160, 928235795890621845, 903594997406207510, -2280424644955342039, 98877736834295, 96713158109300, -11572695728783, 624544652148249, 324074558074171, -149220944817, 201589863642502, -145353626339410, -128361271122, 304749508749219, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],19508152330979⟩

def v303 (x : Fin dimension → ℝ) : ℝ := v301 x+v302 x

theorem h303 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m303.Mem u ((D : ℝ)*v303 x) := by simpa only [v303,mul_add,mul_neg] using (round_mem (b := m303) hu (add_mem (h301 hu hx) (h302 hu hx)) (by decide +kernel))

def m304 : Model dimension := ⟨5425743331424009327296347,![0, 0, 0, 509005717791152164645, 629870344708184250459, -256818356924662719202, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7787, -40321368924358943, 78349905047950778, -83993844987225569, 0, 0, 0, 4157841822810515341, 1997747600913057075, -1740065408179774160, 928235795890621845, 903594997406207510, -2280424644955342039, 98877736834295, 96713158109300, -11572695728783, 624544652148249, 324074558074171, -149220944817, 201589863642502, -145353626339410, -128361271122, 304749508749219, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 111478998359412601, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],20000221165499⟩

def v304 (x : Fin dimension → ℝ) : ℝ := v290 x+v303 x

theorem h304 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m304.Mem u ((D : ℝ)*v304 x) := by simpa only [v304,mul_add,mul_neg] using (round_mem (b := m304) hu (add_mem (h290 hu hx) (h303 hu hx)) (by decide +kernel))

def m305 : Model dimension := ⟨-3864964255049820004958505,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -8170, 0, 0, 0, -541687807220444, 0, 0, 1425942242280481280, 2897787336955638937, -397249295338262874, 1661180344797101598, 589542878966905978, -2582949945492473634, 0, 141090899923632, 39555553941554, 497563427934423, 0, -155883593838, 0, 0, 0, 318356439188482, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],7258490442615⟩

def v305 (x : Fin dimension → ℝ) : ℝ := v26 x*v270 x

theorem h305 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m305.Mem u ((D : ℝ)*v305 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h26 hu hx) (h270 hu hx) (by decide +kernel)

def m306 : Model dimension := ⟨-6633775093782757399057399,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -7795, 0, 0, 0, 0, -929746007210734, 0, -54184538543915080, 759478047408816504, 2076383933246457387, 1850732362159546366, 1057255257534161231, -2980946913061637820, -36320502212951, 0, 94550455844547, 474739773924978, 0, 0, -385544890135233, 277991893467259, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],9943197927775⟩

def v306 (x : Fin dimension → ℝ) : ℝ := v27 x*v271 x

theorem h306 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m306.Mem u ((D : ℝ)*v306 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h27 hu hx) (h271 hu hx) (by decide +kernel)

def m307 : Model dimension := ⟨-10498739348832577404015904,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -15965, 0, 0, 0, -541687807220444, -929746007210734, 0, 1371757703736566200, 3657265384364455441, 1679134637908194513, 3511912706956647964, 1646798136501067209, -5563896858554111454, -36320502212951, 141090899923632, 134106009786101, 972303201859401, 0, -155883593838, -385544890135233, 277991893467259, 0, 318356439188482, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],17201688370390⟩

def v307 (x : Fin dimension → ℝ) : ℝ := v305 x+v306 x

theorem h307 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m307.Mem u ((D : ℝ)*v307 x) := by simpa only [v307,mul_add,mul_neg] using (round_mem (b := m307) hu (add_mem (h305 hu hx) (h306 hu hx)) (by decide +kernel))

def m308 : Model dimension := ⟨2847312234354176106535211,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3265, 0, 0, 0, 0, 0, 831152819601143, -1386587552113084456, 190132066598445753, 137487425184958404, -153353280267350910, -447425773140002349, 685400884534045047, -40068550404307, 19233741369620, 0, -198858462295501, -162544901600907, 0, 0, 0, 64381697557, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3691913808320⟩

def v308 (x : Fin dimension → ℝ) : ℝ := v28 x*v272 x

theorem h308 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m308.Mem u ((D : ℝ)*v308 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h28 hu hx) (h272 hu hx) (by decide +kernel)

def m309 : Model dimension := ⟨-7651427114478401297480693,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -12700, 0, 0, 0, -541687807220444, -929746007210734, 831152819601143, -14829848376518256, 3847397450962901194, 1816622063093152917, 3358559426689297054, 1199372363361064860, -4878495974020066407, -76389052617258, 160324641293252, 134106009786101, 773444739563900, -162544901600907, -155883593838, -385544890135233, 277991893467259, 64381697557, 318356439188482, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],20893602178710⟩

def v309 (x : Fin dimension → ℝ) : ℝ := v307 x+v308 x

theorem h309 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m309.Mem u ((D : ℝ)*v309 x) := by simpa only [v309,mul_add,mul_neg] using (round_mem (b := m309) hu (add_mem (h307 hu hx) (h308 hu hx)) (by decide +kernel))

def m310 : Model dimension := ⟨-14868756945307579958464586,![0, 0, 0, -1279528750092556960700, -385687016258687077656, -226753903238150119224, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -24189, 0, 0, 0, -36543658989225597, 71009300732863089, -76124459815964723, -14829848376518256, 3847397450962901194, 1816622063093152917, 3358559426689297054, 1199372363361064860, -4878495974020066407, -76389052617258, 160324641293252, 134106009786101, 773444739563900, -162544901600907, -155883593838, -385544890135233, 277991893467259, 64381697557, 318356439188482, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 113433855281536341, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],21339569073643⟩

def v310 (x : Fin dimension → ℝ) : ℝ := v298 x+v309 x

theorem h310 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m310.Mem u ((D : ℝ)*v310 x) := by simpa only [v310,mul_add,mul_neg] using (round_mem (b := m310) hu (add_mem (h298 hu hx) (h309 hu hx)) (by decide +kernel))

def m311 : Model dimension := ⟨-3376272538198770795219113,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -5374, 0, 0, 0, 0, 0, 0, 0, 0, 0, 818563692401599311, 1220014462741158701, -580776275623778401, 0, 0, 0, 327256391551187, 0, -60430734273532, 0, 0, 0, -23715440792994, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],821222622089⟩

def v311 (x : Fin dimension → ℝ) : ℝ := v169 x*v248 x

theorem h311 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m311.Mem u ((D : ℝ)*v311 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h169 hu hx) (h248 hu hx) (by decide +kernel)

def m312 : Model dimension := ⟨452962345281983025807159,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 721, 0, 0, 0, 0, 0, 0, 0, 0, 0, -493647454947667775, -76831663854581103, 1294518950350917770, 0, 0, 0, -43904874665310, 0, 0, 28720534248813, -25145182169352, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1116543512752⟩

def v312 (x : Fin dimension → ℝ) : ℝ := v169 x*v252 x

theorem h312 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m312.Mem u ((D : ℝ)*v312 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h169 hu hx) (h252 hu hx) (by decide +kernel)

def m313 : Model dimension := ⟨-1576818864211689494420227,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2510, 0, 0, 0, 0, 0, 0, 0, 0, 0, -499630849260810667, 451255178064758158, -496311209562784871, 0, 0, 0, 152838387835555, 30622328877819, 0, 0, 0, 51983090415126, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],774920859114⟩

def v313 (x : Fin dimension → ℝ) : ℝ := v169 x*v256 x

theorem h313 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m313.Mem u ((D : ℝ)*v313 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h169 hu hx) (h256 hu hx) (by decide +kernel)

def m314 : Model dimension := ⟨-6752545076397541590438226,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -10748, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1637127384803198622, 2440028925482317402, -1161552551247556802, 0, 0, 0, 654512783102374, 0, -120861468547064, 0, 0, 0, -47430881585988, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1642445244178⟩

def v314 (x : Fin dimension → ℝ) : ℝ := v311 x+v311 x

theorem h314 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m314.Mem u ((D : ℝ)*v314 x) := by simpa only [v314,mul_add,mul_neg] using (round_mem (b := m314) hu (add_mem (h311 hu hx) (h311 hu hx)) (by decide +kernel))

def m315 : Model dimension := ⟨905924690563966051614318,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1442, 0, 0, 0, 0, 0, 0, 0, 0, 0, -987294909895335550, -153663327709162206, 2589037900701835540, 0, 0, 0, -87809749330620, 0, 0, 57441068497626, -50290364338704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2233087025504⟩

def v315 (x : Fin dimension → ℝ) : ℝ := v312 x+v312 x

theorem h315 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m315.Mem u ((D : ℝ)*v315 x) := by simpa only [v315,mul_add,mul_neg] using (round_mem (b := m315) hu (add_mem (h312 hu hx) (h312 hu hx)) (by decide +kernel))

def m316 : Model dimension := ⟨-3153637728423378988840454,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -5020, 0, 0, 0, 0, 0, 0, 0, 0, 0, -999261698521621334, 902510356129516316, -992622419125569742, 0, 0, 0, 305676775671110, 61244657755638, 0, 0, 0, 103966180830252, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1549841718228⟩

def v316 (x : Fin dimension → ℝ) : ℝ := v313 x+v313 x

theorem h316 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m316.Mem u ((D : ℝ)*v316 x) := by simpa only [v316,mul_add,mul_neg] using (round_mem (b := m316) hu (add_mem (h313 hu hx) (h313 hu hx)) (by decide +kernel))

def m317 : Model dimension := ⟨6186755299255510864105673,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 19695, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2999907859598036663, -2098800081084156034, 3894621095083812361, 0, 0, 0, -1199343472268792, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3270014406787⟩

def v317 (x : Fin dimension → ℝ) : ℝ := v169 x*v169 x

theorem h317 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m317.Mem u ((D : ℝ)*v317 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h169 hu hx) (h169 hu hx) (by decide +kernel)

def m318 : Model dimension := ⟨1433744269661177882919727,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4564, 0, 0, 0, 0, 0, 0, 0, 0, 0, -695211058974288432, -486384614206566773, 902555605884380173, 0, -159489374578548, -44713660219483, -277940818336204, 0, 40713737082676, 0, 0, 0, 85415334629741, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],758286923003⟩

def v318 (x : Fin dimension → ℝ) : ℝ := v317 x*v192 x

theorem h318 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m318.Mem u ((D : ℝ)*v318 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h317 hu hx) (h192 hu hx) (by decide +kernel)

def m319 : Model dimension := ⟨-1962298859345176824405822,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -6247, 0, 0, 0, 0, 0, 0, 0, 0, 0, 951502926216952819, 665691918605638794, -1235285729400722419, 41056752671206, 0, -106879983591612, 380404624679328, 0, 0, -103442059754263, 54942935974881, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1037619964843⟩

def v319 (x : Fin dimension → ℝ) : ℝ := v317 x*v196 x

theorem h319 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m319.Mem u ((D : ℝ)*v319 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h317 hu hx) (h196 hu hx) (by decide +kernel)

def m320 : Model dimension := ⟨1873393784376491718406932,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5964, 0, 0, 0, 0, 0, 0, 0, 0, 0, -908393570786521367, -635531686056030239, 1179319142121164856, 94336246460647, -45283369323233, 0, -363169787327980, -66910656825007, 0, 0, 0, -35022342543890, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],990534952184⟩

def v320 (x : Fin dimension → ℝ) : ℝ := v317 x*v200 x

theorem h320 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m320.Mem u ((D : ℝ)*v320 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h317 hu hx) (h200 hu hx) (by decide +kernel)

def m321 : Model dimension := ⟨-5318800806736363707518499,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -6184, 0, 0, 0, 0, 0, 0, 0, 0, 0, 941916325828910190, 1953644311275750629, -258996945363176629, 0, -159489374578548, -44713660219483, 376571964766170, 0, -80147731464388, 0, 0, 0, 37984453043753, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2400732167181⟩

def v321 (x : Fin dimension → ℝ) : ℝ := v314 x+v318 x

theorem h321 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m321.Mem u ((D : ℝ)*v321 x) := by simpa only [v321,mul_add,mul_neg] using (round_mem (b := m321) hu (add_mem (h314 hu hx) (h318 hu hx)) (by decide +kernel))

def m322 : Model dimension := ⟨-1056374168781210772791504,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4805, 0, 0, 0, 0, 0, 0, 0, 0, 0, -35791983678382731, 512028590896476588, 1353752171301113121, 41056752671206, 0, -106879983591612, 292594875348708, 0, 0, -46000991256637, 4652571636177, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3270706990347⟩

def v322 (x : Fin dimension → ℝ) : ℝ := v315 x+v319 x

theorem h322 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m322.Mem u ((D : ℝ)*v322 x) := by simpa only [v322,mul_add,mul_neg] using (round_mem (b := m322) hu (add_mem (h315 hu hx) (h319 hu hx)) (by decide +kernel))

def m323 : Model dimension := ⟨-1280243944046887270433522,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 944, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1907655269308142701, 266978670073486077, 186696722995595114, 94336246460647, -45283369323233, 0, -57493011656870, -5665999069369, 0, 0, 0, 68943838286362, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2540376670412⟩

def v323 (x : Fin dimension → ℝ) : ℝ := v316 x+v320 x

theorem h323 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m323.Mem u ((D : ℝ)*v323 x) := by simpa only [v323,mul_add,mul_neg] using (round_mem (b := m323) hu (add_mem (h316 hu hx) (h320 hu hx)) (by decide +kernel))

def m324 : Model dimension := ⟨-152418095281206978983713550,![0, 0, 0, 0, 0, 0, -241826093788329865241, 102202462739869356936, -75642414986605049473, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -240353, 0, 0, 0, 0, 0, 0, 0, 0, 0, 941916325828910190, 1953644311275750629, -258996945363176629, 0, -159489374578548, -44713660219483, 376571964766170, 0, -80147731464388, 0, 0, 0, 37984453043753, 0, 0, 0, 0, 0, 0, 25555934500557311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2400732167190⟩

def v324 (x : Fin dimension → ℝ) : ℝ := v152 x+v321 x

theorem h324 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m324.Mem u ((D : ℝ)*v324 x) := by simpa only [v324,mul_add,mul_neg] using (round_mem (b := m324) hu (add_mem (h152 hu hx) (h321 hu hx)) (by decide +kernel))

def m325 : Model dimension := ⟨270480105666108286742761783,![0, 0, 0, 0, 0, 0, -62086087061223633041, -242072603063324949983, -36657155261320604089, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 427457, 0, 0, 0, 0, 0, 0, 0, 0, 0, -35791983678382731, 512028590896476588, 1353752171301113121, 41056752671206, 0, -106879983591612, 292594875348708, 0, 0, -46000991256637, 4652571636177, 0, 0, 0, 0, 0, 0, 0, 0, 0, 25555934500557311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3270706990356⟩

def v325 (x : Fin dimension → ℝ) : ℝ := v153 x+v322 x

theorem h325 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m325.Mem u ((D : ℝ)*v325 x) := by simpa only [v325,mul_add,mul_neg] using (round_mem (b := m325) hu (add_mem (h153 hu hx) (h322 hu hx)) (by decide +kernel))

def m326 : Model dimension := ⟨-313364384829905736778560039,![0, 0, 0, 0, 0, 0, -417515729019388766009, -23198842481341619567, 49263315473660896159, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -495866, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1907655269308142701, 266978670073486077, 186696722995595114, 94336246460647, -45283369323233, 0, -57493011656870, -5665999069369, 0, 0, 0, 68943838286362, 0, 0, 0, 0, 0, 0, 0, 0, 0, 25555934500557311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2540376670420⟩

def v326 (x : Fin dimension → ℝ) : ℝ := v154 x+v323 x

theorem h326 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m326.Mem u ((D : ℝ)*v326 x) := by simpa only [v326,mul_add,mul_neg] using (round_mem (b := m326) hu (add_mem (h154 hu hx) (h323 hu hx)) (by decide +kernel))

def m327 : Model dimension := ⟨152418095281206978983713550,![0, 0, 0, 0, 0, 0, 241826093788329865241, -102202462739869356936, 75642414986605049473, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 240353, 0, 0, 0, 0, 0, 0, 0, 0, 0, -941916325828910190, -1953644311275750629, 258996945363176629, 0, 159489374578548, 44713660219483, -376571964766170, 0, 80147731464388, 0, 0, 0, -37984453043753, 0, 0, 0, 0, 0, 0, -25555934500557311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2400732167190⟩

def v327 (x : Fin dimension → ℝ) : ℝ := -(v324 x)

theorem h327 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m327.Mem u ((D : ℝ)*v327 x) := by simpa only [v327,mul_add,mul_neg] using (round_mem (b := m327) hu (neg_mem (h324 hu hx)) (by decide +kernel))

def m328 : Model dimension := ⟨-270480105666108286742761783,![0, 0, 0, 0, 0, 0, 62086087061223633041, 242072603063324949983, 36657155261320604089, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -427457, 0, 0, 0, 0, 0, 0, 0, 0, 0, 35791983678382731, -512028590896476588, -1353752171301113121, -41056752671206, 0, 106879983591612, -292594875348708, 0, 0, 46000991256637, -4652571636177, 0, 0, 0, 0, 0, 0, 0, 0, 0, -25555934500557311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3270706990356⟩

def v328 (x : Fin dimension → ℝ) : ℝ := -(v325 x)

theorem h328 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m328.Mem u ((D : ℝ)*v328 x) := by simpa only [v328,mul_add,mul_neg] using (round_mem (b := m328) hu (neg_mem (h325 hu hx)) (by decide +kernel))

def m329 : Model dimension := ⟨-118062010384901307759048233,![0, 0, 0, 0, 0, 0, 303912180849553498282, 139870140323455593047, 112299570247925653562, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -187104, 0, 0, 0, 0, 0, 0, 0, 0, 0, -906124342150527459, -2465672902172227217, -1094755225937936492, -41056752671206, 159489374578548, 151593643811095, -669166840114878, 0, 80147731464388, 46000991256637, -4652571636177, 0, -37984453043753, 0, 0, 0, 0, 0, 0, -25555934500557311, -25555934500557311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5671439157546⟩

def v329 (x : Fin dimension → ℝ) : ℝ := v327 x+v328 x

theorem h329 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m329.Mem u ((D : ℝ)*v329 x) := by simpa only [v329,mul_add,mul_neg] using (round_mem (b := m329) hu (add_mem (h327 hu hx) (h328 hu hx)) (by decide +kernel))

def m330 : Model dimension := ⟨-431426395214807044537608272,![0, 0, 0, 0, 0, 0, -113603548169835267727, 116671297842113973480, 161562885721586549721, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -682970, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2813779611458670160, -2198694232098741140, -908058502942341378, 53279493789441, 114206005255315, 151593643811095, -726659851771748, -5665999069369, 80147731464388, 46000991256637, -4652571636177, 68943838286362, -37984453043753, 0, 0, 0, 0, 0, 0, -25555934500557311, -25555934500557311, 25555934500557311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],8211815827966⟩

def v330 (x : Fin dimension → ℝ) : ℝ := v329 x+v326 x

theorem h330 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m330.Mem u ((D : ℝ)*v330 x) := by simpa only [v330,mul_add,mul_neg] using (round_mem (b := m330) hu (add_mem (h329 hu hx) (h326 hu hx)) (by decide +kernel))

def m331 : Model dimension := ⟨431426395214807044537608272,![0, 0, 0, 0, 0, 0, 113603548169835267727, -116671297842113973480, -161562885721586549721, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 682970, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2813779611458670160, 2198694232098741140, 908058502942341378, -53279493789441, -114206005255315, -151593643811095, 726659851771748, 5665999069369, -80147731464388, -46000991256637, 4652571636177, -68943838286362, 37984453043753, 0, 0, 0, 0, 0, 0, 25555934500557311, 25555934500557311, -25555934500557311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],8211815827966⟩

def v331 (x : Fin dimension → ℝ) : ℝ := -(v330 x)

theorem h331 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m331.Mem u ((D : ℝ)*v331 x) := by simpa only [v331,mul_add,mul_neg] using (round_mem (b := m331) hu (neg_mem (h330 hu hx)) (by decide +kernel))

def m332 : Model dimension := ⟨1355365993771564538725016129,![0, 0, 0, 0, 0, 0, 356896072352088677888, -366533692185571955664, -507564774875703605693, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4303235, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8839749356179300977, 6907401647051656928, 2852749921873405321, -167382466275891, -358788747105935, -476245477727844, 2282869251984772, 17800261051576, -251791524370409, -144516376189699, 14616484872514, -216593455870718, 119331678632881, 0, 0, 0, 0, 0, 0, 80286336082572790, 80286336082572790, -80286336082572790, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],25798180277777⟩

def v332 (x : Fin dimension → ℝ) : ℝ := v331 x*v21 x

theorem h332 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m332.Mem u ((D : ℝ)*v332 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h331 hu hx) (h21 hu hx) (by decide +kernel)

def m333 : Model dimension := ⟨672801321686328077425928909,![0, 0, 0, 0, 0, 0, 177162589504672826124, -181946687225639238374, -251954271353330296865, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2136118, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4388036203906473741, 3428822162361215919, 1416100098937913698, -83088365102155, -178102109960226, -236407426728189, -64080282815723414, 8836018622938, -124988874713038, -71737677758304, 7255597665742, -107516614735864, 59236037699189, 0, 0, 0, 0, 0, 0, 39853997575515216, 39853997575515216, -39853997575515216, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],12866314213925⟩

def v333 (x : Fin dimension → ℝ) : ℝ := v332 x*v161 x

theorem h333 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m333.Mem u ((D : ℝ)*v333 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h332 hu hx) (h161 hu hx) (by decide +kernel)

def m334 : Model dimension := ⟨27169923471463870339646189,![0, 0, 0, 0, 0, 0, 43149473330842779604, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -5063997718442572, -1300123565243780, -8743054424138021, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],23992216239⟩

def v334 (x : Fin dimension → ℝ) : ℝ := v37 x*v6 x

theorem h334 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m334.Mem u ((D : ℝ)*v334 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h37 hu hx) (h6 hu hx) (by decide +kernel)

def m335 : Model dimension := ⟨-56040886531068604532004625,![0, 0, 0, 0, 0, 0, 0, 53035706102092780159, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -3591496332072392, 8506672370606091, 815230430328541, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],12220921031⟩

def v335 (x : Fin dimension → ℝ) : ℝ := v44 x*v7 x

theorem h335 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m335.Mem u ((D : ℝ)*v335 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h44 hu hx) (h7 hu hx) (by decide +kernel)

def m336 : Model dimension := ⟨-28870963059604734192358436,![0, 0, 0, 0, 0, 0, 43149473330842779604, 53035706102092780159, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -8655494050514964, 7206548805362311, -7927823993809480, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],36213137270⟩

def v336 (x : Fin dimension → ℝ) : ℝ := v334 x+v335 x

theorem h336 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m336.Mem u ((D : ℝ)*v336 x) := by simpa only [v336,mul_add,mul_neg] using (round_mem (b := m336) hu (add_mem (h334 hu hx) (h335 hu hx)) (by decide +kernel))

def m337 : Model dimension := ⟨32302155705915011968238128,![0, 0, 0, 0, 0, 0, 0, 0, -21591614539542246131, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3763476410636492, 1823822509255535, -2451023354128749, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5373027102⟩

def v337 (x : Fin dimension → ℝ) : ℝ := v51 x*v8 x

theorem h337 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m337.Mem u ((D : ℝ)*v337 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h51 hu hx) (h8 hu hx) (by decide +kernel)

def m338 : Model dimension := ⟨3431192646310277775879692,![0, 0, 0, 0, 0, 0, 43149473330842779604, 53035706102092780159, -21591614539542246131, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4892017639878472, 9030371314617846, -10378847347938229, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],41586164372⟩

def v338 (x : Fin dimension → ℝ) : ℝ := v336 x+v337 x

theorem h338 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m338.Mem u ((D : ℝ)*v338 x) := by simpa only [v338,mul_add,mul_neg] using (round_mem (b := m338) hu (add_mem (h336 hu hx) (h337 hu hx)) (by decide +kernel))

def m339 : Model dimension := scale D (seed 57)

def v339 (x : Fin dimension → ℝ) : ℝ := x 57

theorem h339 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m339.Mem u ((D : ℝ)*v339 x) := by exact scale_mem D (hx 57)

def m340 : Model dimension := ⟨3431192646310277775879692,![0, 0, 0, 0, 0, 0, 43149473330842779604, 53035706102092780159, -21591614539542246131, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4892017639878472, 9030371314617846, -10378847347938229, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13395748372221456, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],41586164372⟩

def v340 (x : Fin dimension → ℝ) : ℝ := v338 x+v339 x

theorem h340 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m340.Mem u ((D : ℝ)*v340 x) := by simpa only [v340,mul_add,mul_neg] using (round_mem (b := m340) hu (add_mem (h338 hu hx) (h339 hu hx)) (by decide +kernel))

def m341 : Model dimension := ⟨10779409610699690441757454,![0, 0, 0, 0, 0, 0, 135558068422444382316, 166616584668282046928, -67832057616568486691, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 17160, -15368726678673886, 28369748181191428, -32606110581012649, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 42083984675508357, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],130646788485⟩

def v341 (x : Fin dimension → ℝ) : ℝ := v21 x*v340 x

theorem h341 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m341.Mem u ((D : ℝ)*v341 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h340 hu hx) (by decide +kernel)

def m342 : Model dimension := ⟨-68299229270773611259071204,![0, 0, 0, 0, 0, 0, -108468313318277408393, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4589551661605035, -1178314960021694, -7923917464194090, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],21744384988⟩

def v342 (x : Fin dimension → ℝ) : ℝ := v56 x*v6 x

theorem h342 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m342.Mem u ((D : ℝ)*v342 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h56 hu hx) (h6 hu hx) (by decide +kernel)

def m343 : Model dimension := ⟨34315383310629211859059386,![0, 0, 0, 0, 0, 0, 0, -32475228296651417435, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -3255008962283032, 7709682050420100, 738851473506611, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],11075942686⟩

def v343 (x : Fin dimension → ℝ) : ℝ := v61 x*v7 x

theorem h343 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m343.Mem u ((D : ℝ)*v343 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h61 hu hx) (h7 hu hx) (by decide +kernel)

def m344 : Model dimension := ⟨-33983845960144399400011818,![0, 0, 0, 0, 0, 0, -108468313318277408393, -32475228296651417435, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -7844560623888067, 6531367090398406, -7185065990687479, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],32820327674⟩

def v344 (x : Fin dimension → ℝ) : ℝ := v342 x+v343 x

theorem h344 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m344.Mem u ((D : ℝ)*v344 x) := by simpa only [v344,mul_add,mul_neg] using (round_mem (b := m344) hu (add_mem (h342 hu hx) (h343 hu hx)) (by decide +kernel))

def m345 : Model dimension := ⟨28520702246652031717270993,![0, 0, 0, 0, 0, 0, 0, 0, -19063991112952361781, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3410876223530439, 1652948538531512, -2221386922550602, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4869628081⟩

def v345 (x : Fin dimension → ℝ) : ℝ := v66 x*v8 x

theorem h345 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m345.Mem u ((D : ℝ)*v345 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h66 hu hx) (h8 hu hx) (by decide +kernel)

def m346 : Model dimension := ⟨-5463143713492367682740825,![0, 0, 0, 0, 0, 0, -108468313318277408393, -32475228296651417435, -19063991112952361781, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4433684400357628, 8184315628929918, -9406452913238081, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],37689955755⟩

def v346 (x : Fin dimension → ℝ) : ℝ := v344 x+v345 x

theorem h346 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m346.Mem u ((D : ℝ)*v346 x) := by simpa only [v346,mul_add,mul_neg] using (round_mem (b := m346) hu (add_mem (h344 hu hx) (h345 hu hx)) (by decide +kernel))

def m347 : Model dimension := scale D (seed 58)

def v347 (x : Fin dimension → ℝ) : ℝ := x 58

theorem h347 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m347.Mem u ((D : ℝ)*v347 x) := by exact scale_mem D (hx 58)

def m348 : Model dimension := ⟨-5463143713492367682740825,![0, 0, 0, 0, 0, 0, -108468313318277408393, -32475228296651417435, -19063991112952361781, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4433684400357628, 8184315628929918, -9406452913238081, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13630651554146699, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],37689955755⟩

def v348 (x : Fin dimension → ℝ) : ℝ := v346 x+v347 x

theorem h348 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m348.Mem u ((D : ℝ)*v348 x) := by simpa only [v348,mul_add,mul_neg] using (round_mem (b := m348) hu (add_mem (h346 hu hx) (h347 hu hx)) (by decide +kernel))

def m349 : Model dimension := ⟨-17162972155812884506653583,![0, 0, 0, 0, 0, 0, -340763256267976234606, -102023938640411467583, -59891294428552245967, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -27322, 0, 0, 0, -13928830340499192, 25711785854506359, -29551243368567064, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 42821954786149567, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],118406488117⟩

def v349 (x : Fin dimension → ℝ) : ℝ := v21 x*v348 x

theorem h349 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m349.Mem u ((D : ℝ)*v349 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h348 hu hx) (by decide +kernel)

def m350 : Model dimension := ⟨-3439882292693593239412201,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -3999, -555700801618922, 0, 0, 0, 0, 0, 0, 0, 0, 609175152097114033, 1263500310834657949, -167503736009093485, 0, -103148189868415, -28918121512600, 243544227466346, 0, -51834759804265, 0, 0, 0, 24566072724019, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1552979656775⟩

def v350 (x : Fin dimension → ℝ) : ℝ := v23 x*v321 x

theorem h350 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m350.Mem u ((D : ℝ)*v350 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h23 hu hx) (h321 hu hx) (by decide +kernel)

def m351 : Model dimension := ⟨373174528545178831169295,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697, 0, -110368482244674, 0, 0, 0, 0, 0, 0, 0, 12643869028232130, -180879118077923485, -478226222508982806, -14503700274449, 0, 37756401724337, -103362007411603, 0, 0, 16250301012767, -1643566529894, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1155608025530⟩

def v351 (x : Fin dimension → ℝ) : ℝ := v24 x*v322 x

theorem h351 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m351.Mem u ((D : ℝ)*v351 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h24 hu hx) (h322 hu hx) (by decide +kernel)

def m352 : Model dimension := ⟨-3066707764148414408242906,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2302, -555700801618922, -110368482244674, 0, 0, 0, 0, 0, 0, 0, 621819021125346163, 1082621192756734464, -645729958518076291, -14503700274449, -103148189868415, 8838280211737, 140182220054743, 0, -51834759804265, 16250301012767, -1643566529894, 0, 24566072724019, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2708587682305⟩

def v352 (x : Fin dimension → ℝ) : ℝ := v350 x+v351 x

theorem h352 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m352.Mem u ((D : ℝ)*v352 x) := by simpa only [v352,mul_add,mul_neg] using (round_mem (b := m352) hu (add_mem (h350 hu hx) (h351 hu hx)) (by decide +kernel))

def m353 : Model dimension := ⟨827985223262635681961581,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -611, 0, 0, -133758080406693, 0, 0, 0, 0, 0, 0, 1233757348676353839, -172665838237357904, -120744275800494550, -61011042817803, 29286575291785, 0, 37183041805517, 3664429366194, 0, 0, 0, -44588751699673, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1643210450750⟩

def v353 (x : Fin dimension → ℝ) : ℝ := v25 x*v323 x

theorem h353 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m353.Mem u ((D : ℝ)*v353 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h25 hu hx) (h323 hu hx) (by decide +kernel)

def m354 : Model dimension := ⟨-2238722540885778726281325,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2913, -555700801618922, -110368482244674, -133758080406693, 0, 0, 0, 0, 0, 0, 1855576369801700002, 909955354519376560, -766474234318570841, -75514743092252, -73861614576630, 8838280211737, 177365261860260, 3664429366194, -51834759804265, 16250301012767, -1643566529894, -44588751699673, 24566072724019, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4351798133055⟩

def v354 (x : Fin dimension → ℝ) : ℝ := v352 x+v353 x

theorem h354 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m354.Mem u ((D : ℝ)*v354 x) := by simpa only [v354,mul_add,mul_neg] using (round_mem (b := m354) hu (add_mem (h352 hu hx) (h353 hu hx)) (by decide +kernel))

def m355 : Model dimension := ⟨8540687069813911715476129,![0, 0, 0, 0, 0, 0, 135558068422444382316, 166616584668282046928, -67832057616568486691, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 14247, -15924427480292808, 28259379698946754, -32739868661419342, 0, 0, 0, 0, 0, 0, 1855576369801700002, 909955354519376560, -766474234318570841, -75514743092252, -73861614576630, 8838280211737, 177365261860260, 3664429366194, -51834759804265, 16250301012767, -1643566529894, -44588751699673, 24566072724019, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 42083984675508357, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4482444921540⟩

def v355 (x : Fin dimension → ℝ) : ℝ := v341 x+v354 x

theorem h355 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m355.Mem u ((D : ℝ)*v355 x) := by simpa only [v355,mul_add,mul_neg] using (round_mem (b := m355) hu (add_mem (h341 hu hx) (h354 hu hx)) (by decide +kernel))

def m356 : Model dimension := ⟨-3593471511813394673116200,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4178, 0, 0, 0, -503637181378859, 0, 0, 0, 0, 0, 636374552529074131, 1319915039475492682, -174982703550491751, 0, -107753710809978, -30209302815799, 254418369234842, 0, -54149158845915, 0, 0, 0, 25662936978513, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1622273905245⟩

def v356 (x : Fin dimension → ℝ) : ℝ := v26 x*v321 x

theorem h356 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m356.Mem u ((D : ℝ)*v356 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h26 hu hx) (h321 hu hx) (by decide +kernel)

def m357 : Model dimension := ⟨-713704201240825666318351,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -3246, 0, 0, 0, 0, -100028056732747, 0, 0, 0, 0, -24181667705371074, 345935149947728614, 914617794196180179, 27738634412609, 0, -72209919148149, 197682031584359, 0, 0, -31079045371758, 3143355850082, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2209924900778⟩

def v357 (x : Fin dimension → ℝ) : ℝ := v27 x*v322 x

theorem h357 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m357.Mem u ((D : ℝ)*v357 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h27 hu hx) (h322 hu hx) (by decide +kernel)

def m358 : Model dimension := ⟨-4307175713054220339434551,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -7424, 0, 0, 0, -503637181378859, -100028056732747, 0, 0, 0, 0, 612192884823703057, 1665850189423221296, 739635090645688428, 27738634412609, -107753710809978, -102419221963948, 452100400819201, 0, -54149158845915, -31079045371758, 3143355850082, 0, 25662936978513, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],3832198806023⟩

def v358 (x : Fin dimension → ℝ) : ℝ := v356 x+v357 x

theorem h358 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m358.Mem u ((D : ℝ)*v358 x) := by simpa only [v358,mul_add,mul_neg] using (round_mem (b := m358) hu (add_mem (h356 hu hx) (h357 hu hx)) (by decide +kernel))

def m359 : Model dimension := ⟨-415289547695464661286714,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 306, 0, 0, 0, 0, 0, -121226282932142, 0, 0, 0, -618811202063248380, 86603378719121771, 60561268818801457, 30601087633417, -14689161430381, 0, -18649763521754, -1837954556788, 0, 0, 0, 22364218594018, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],824278975838⟩

def v359 (x : Fin dimension → ℝ) : ℝ := v28 x*v323 x

theorem h359 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m359.Mem u ((D : ℝ)*v359 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h28 hu hx) (h323 hu hx) (by decide +kernel)

def m360 : Model dimension := ⟨-4722465260749685000721265,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -7118, 0, 0, 0, -503637181378859, -100028056732747, -121226282932142, 0, 0, 0, -6618317239545323, 1752453568142343067, 800196359464489885, 58339722046026, -122442872240359, -102419221963948, 433450637297447, -1837954556788, -54149158845915, -31079045371758, 3143355850082, 22364218594018, 25662936978513, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4656477781861⟩

def v360 (x : Fin dimension → ℝ) : ℝ := v358 x+v359 x

theorem h360 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m360.Mem u ((D : ℝ)*v360 x) := by simpa only [v360,mul_add,mul_neg] using (round_mem (b := m360) hu (add_mem (h358 hu hx) (h359 hu hx)) (by decide +kernel))

def m361 : Model dimension := ⟨-21885437416562569507374848,![0, 0, 0, 0, 0, 0, -340763256267976234606, -102023938640411467583, -59891294428552245967, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -34440, 0, 0, 0, -14432467521878051, 25611757797773612, -29672469651499206, 0, 0, 0, -6618317239545323, 1752453568142343067, 800196359464489885, 58339722046026, -122442872240359, -102419221963948, 433450637297447, -1837954556788, -54149158845915, -31079045371758, 3143355850082, 22364218594018, 25662936978513, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 42821954786149567, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4774884269978⟩

def v361 (x : Fin dimension → ℝ) : ℝ := v349 x+v360 x

theorem h361 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m361.Mem u ((D : ℝ)*v361 x) := by simpa only [v361,mul_add,mul_neg] using (round_mem (b := m361) hu (add_mem (h349 hu hx) (h360 hu hx)) (by decide +kernel))

def m362 : Model dimension := ⟨740210307909820369889443,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1178, 0, 0, 0, 0, 0, 0, 614217897874441307, 421033862819943716, -807901931592211560, 0, 0, 0, 59549790120324, 0, 0, -71747334261349, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],326947896⟩

def v362 (x : Fin dimension → ℝ) : ℝ := v162 x*v73 x

theorem h362 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m362.Mem u ((D : ℝ)*v362 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h162 hu hx) (h73 hu hx) (by decide +kernel)

def m363 : Model dimension := ⟨-1485072980747197226202558,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2364, 0, 0, 0, 0, 0, 0, -1232296274014873822, -844714004887508739, 1620881683057072963, 0, 0, 0, 0, 95962666080597, 0, 143945614393076, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],597404609⟩

def v363 (x : Fin dimension → ℝ) : ℝ := v162 x*v74 x

theorem h363 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m363.Mem u ((D : ℝ)*v363 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h162 hu hx) (h74 hu hx) (by decide +kernel)

def m364 : Model dimension := ⟨1551380830853972697843333,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2470, 0, 0, 0, 0, 0, 0, 1287317756247621918, 882430110658279387, -1693253331504202105, 0, 0, 0, 0, 0, 67058546186850, -150372722250025, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],541433759⟩

def v364 (x : Fin dimension → ℝ) : ℝ := v162 x*v75 x

theorem h364 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m364.Mem u ((D : ℝ)*v364 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h162 hu hx) (h75 hu hx) (by decide +kernel)

def m365 : Model dimension := ⟨-3894819059634706092817704,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1178, 0, 0, 0, 0, 0, 0, 2519614030262495741, 421033862819943716, -807901931592211560, 0, 0, 0, 59549790120324, 0, 0, -71747334261349, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],326947896⟩

def v365 (x : Fin dimension → ℝ) : ℝ := v362 x+v67 x

theorem h365 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m365.Mem u ((D : ℝ)*v365 x) := by simpa only [v365,mul_add,mul_neg] using (round_mem (b := m365) hu (add_mem (h362 hu hx) (h67 hu hx)) (by decide +kernel))

def m366 : Model dimension := ⟨-2210697013054023995917009,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2364, 0, 0, 0, 0, 0, 0, -1232296274014873822, 461396247838335671, 1620881683057072963, 0, 0, 0, 0, 95962666080597, 0, 143945614393076, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],597404609⟩

def v366 (x : Fin dimension → ℝ) : ℝ := v363 x+v68 x

theorem h366 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m366.Mem u ((D : ℝ)*v366 x) := by simpa only [v366,mul_add,mul_neg] using (round_mem (b := m366) hu (add_mem (h363 hu hx) (h68 hu hx)) (by decide +kernel))

def m367 : Model dimension := ⟨-6105516072688730088734711,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2470, 0, 0, 0, 0, 0, 0, 1287317756247621918, 882430110658279387, 812979751464861403, 0, 0, 0, 0, 0, 67058546186850, -150372722250025, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],541433759⟩

def v367 (x : Fin dimension → ℝ) : ℝ := v364 x+v69 x

theorem h367 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m367.Mem u ((D : ℝ)*v367 x) := by simpa only [v367,mul_add,mul_neg] using (round_mem (b := m367) hu (add_mem (h364 hu hx) (h69 hu hx)) (by decide +kernel))

def m368 : Model dimension := ⟨-1115262303678515342180352,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -46656646184960, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v368 (x : Fin dimension → ℝ) : ℝ := -(v79 x)

theorem h368 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m368.Mem u ((D : ℝ)*v368 x) := by simpa only [v368,mul_add,mul_neg] using (round_mem (b := m368) hu (neg_mem (h79 hu hx)) (by decide +kernel))

def m369 : Model dimension := ⟨7063666224281698668328591,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2312058553401055953, 0, 0, 0, 0, 0, 0, 0, 0, 0, 295506245219568, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],96724241⟩

def v369 (x : Fin dimension → ℝ) : ℝ := v368 x*v69 x

theorem h369 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m369.Mem u ((D : ℝ)*v369 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h368 hu hx) (h69 hu hx) (by decide +kernel)

def m370 : Model dimension := ⟨-44738695429304919020291559,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 29287477678306574317, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1871629191210849, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4794370967655⟩

def v370 (x : Fin dimension → ℝ) : ℝ := v369 x*v69 x

theorem h370 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m370.Mem u ((D : ℝ)*v370 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h369 hu hx) (h69 hu hx) (by decide +kernel)

def m371 : Model dimension := ⟨-118958427866063983850643,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 428246076112085775, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5945059188941, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],385439032775⟩

def v371 (x : Fin dimension → ℝ) : ℝ := v178 x*v68 x

theorem h371 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m371.Mem u ((D : ℝ)*v371 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h178 hu hx) (h68 hu hx) (by decide +kernel)

def m372 : Model dimension := ⟨118958427866063983850643,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -428246076112085775, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -5945059188941, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],385439032775⟩

def v372 (x : Fin dimension → ℝ) : ℝ := -(v371 x)

theorem h372 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m372.Mem u ((D : ℝ)*v372 x) := by simpa only [v372,mul_add,mul_neg] using (round_mem (b := m372) hu (neg_mem (h371 hu hx)) (by decide +kernel))

def m373 : Model dimension := ⟨-44619737001438855036440916,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -428246076112085775, 29287477678306574317, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1871629191210849, 0, -5945059188941, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5179810000430⟩

def v373 (x : Fin dimension → ℝ) : ℝ := v370 x+v372 x

theorem h373 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m373.Mem u ((D : ℝ)*v373 x) := by simpa only [v373,mul_add,mul_neg] using (round_mem (b := m373) hu (add_mem (h370 hu hx) (h372 hu hx)) (by decide +kernel))

def m374 : Model dimension := ⟨1108493460637511979466752,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -63252099137536, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v374 (x : Fin dimension → ℝ) : ℝ := -(v77 x)

theorem h374 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m374.Mem u ((D : ℝ)*v374 x) := by simpa only [v374,mul_add,mul_neg] using (round_mem (b := m374) hu (neg_mem (h77 hu hx)) (by decide +kernel))

def m375 : Model dimension := ⟨-4249971057300890011203959,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1747104014495652263, 0, 0, 0, 0, 0, 0, 0, 0, 0, 242508954895821, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],99692061⟩

def v375 (x : Fin dimension → ℝ) : ℝ := v374 x*v67 x

theorem h375 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m375.Mem u ((D : ℝ)*v375 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h374 hu hx) (h67 hu hx) (by decide +kernel)

def m376 : Model dimension := ⟨16294416367154172740473450,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -13396816055965546887, 0, 0, 0, 0, 0, 0, 0, 0, 0, -929780892754008, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2754386852791⟩

def v376 (x : Fin dimension → ℝ) : ℝ := v375 x*v67 x

theorem h376 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m376.Mem u ((D : ℝ)*v376 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h375 hu hx) (h67 hu hx) (by decide +kernel)

def m377 : Model dimension := ⟨-18716608656420602546132451,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 12252531124979083934, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1545462590844085, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2006243025284⟩

def v377 (x : Fin dimension → ℝ) : ℝ := v170 x*v69 x

theorem h377 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m377.Mem u ((D : ℝ)*v377 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h170 hu hx) (h69 hu hx) (by decide +kernel)

def m378 : Model dimension := ⟨18716608656420602546132451,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -12252531124979083934, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1545462590844085, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2006243025284⟩

def v378 (x : Fin dimension → ℝ) : ℝ := -(v377 x)

theorem h378 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m378.Mem u ((D : ℝ)*v378 x) := by simpa only [v378,mul_add,mul_neg] using (round_mem (b := m378) hu (neg_mem (h377 hu hx)) (by decide +kernel))

def m379 : Model dimension := ⟨35011025023574775286605901,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -13396816055965546887, 0, -12252531124979083934, 0, 0, 0, 0, 0, 0, 0, -929780892754008, 0, 0, 0, 0, -1545462590844085, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],4760629878075⟩

def v379 (x : Fin dimension → ℝ) : ℝ := v376 x+v378 x

theorem h379 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m379.Mem u ((D : ℝ)*v379 x) := by simpa only [v379,mul_add,mul_neg] using (round_mem (b := m379) hu (add_mem (h376 hu hx) (h378 hu hx)) (by decide +kernel))

def m380 : Model dimension := ⟨-1162958529322556490612736,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -19183504556032, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],0⟩

def v380 (x : Fin dimension → ℝ) : ℝ := -(v78 x)

theorem h380 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m380.Mem u ((D : ℝ)*v380 x) := by simpa only [v380,mul_add,mul_neg] using (round_mem (b := m380) hu (neg_mem (h78 hu hx)) (by decide +kernel))

def m381 : Model dimension := ⟨698033447347209611104989,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1256447694307131996, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11514363994775, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],20725650⟩

def v381 (x : Fin dimension → ℝ) : ℝ := v380 x*v68 x

theorem h381 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m381.Mem u ((D : ℝ)*v381 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h380 hu hx) (h68 hu hx) (by decide +kernel)

def m382 : Model dimension := ⟨-418975123643713787945650,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1508295426457816707, 0, 0, 0, 0, 0, 0, 0, 0, 0, -6911176100119, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1357477247164⟩

def v382 (x : Fin dimension → ℝ) : ℝ := v381 x*v68 x

theorem h382 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m382.Mem u ((D : ℝ)*v382 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h381 hu hx) (h68 hu hx) (by decide +kernel)

def m383 : Model dimension := ⟨7091609511800217461940303,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -5830524151931672489, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 763479159902062, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1199051420141⟩

def v383 (x : Fin dimension → ℝ) : ℝ := v174 x*v67 x

theorem h383 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m383.Mem u ((D : ℝ)*v383 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h174 hu hx) (h67 hu hx) (by decide +kernel)

def m384 : Model dimension := ⟨-7091609511800217461940303,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5830524151931672489, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -763479159902062, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],1199051420141⟩

def v384 (x : Fin dimension → ℝ) : ℝ := -(v383 x)

theorem h384 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m384.Mem u ((D : ℝ)*v384 x) := by simpa only [v384,mul_add,mul_neg] using (round_mem (b := m384) hu (neg_mem (h383 hu hx)) (by decide +kernel))

def m385 : Model dimension := ⟨-7510584635443931249885953,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5830524151931672489, 1508295426457816707, 0, 0, 0, 0, 0, 0, 0, 0, 0, -6911176100119, 0, -763479159902062, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],2556528667305⟩

def v385 (x : Fin dimension → ℝ) : ℝ := v382 x+v384 x

theorem h385 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m385.Mem u ((D : ℝ)*v385 x) := by simpa only [v385,mul_add,mul_neg] using (round_mem (b := m385) hu (add_mem (h382 hu hx) (h384 hu hx)) (by decide +kernel))

def m386 : Model dimension := ⟨-140177037968828976596750058,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -223149, 0, 0, 0, 0, 0, 0, 0, -1345374726642384115, 92009324716342987662, 0, 0, 0, 0, 0, 0, 0, 0, 0, -5879896517352210, 0, -18676954273134, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],16272853044345⟩

def v386 (x : Fin dimension → ℝ) : ℝ := v21 x*v373 x

theorem h386 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m386.Mem u ((D : ℝ)*v386 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h373 hu hx) (by decide +kernel)

def m387 : Model dimension := ⟨109990379008710931667160402,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 175095, 0, 0, 0, 0, 0, 0, -42087338902915150448, 0, -38492461770114574877, 0, 0, 0, 0, 0, 0, 0, -2920992822124151, 0, 0, 0, 0, -4855213921793626, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],14955959851422⟩

def v387 (x : Fin dimension → ℝ) : ℝ := v21 x*v379 x

theorem h387 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m387.Mem u ((D : ℝ)*v387 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h379 hu hx) (by decide +kernel)

def m388 : Model dimension := ⟨-23595197514875029842982768,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -37561, 0, 0, 0, 0, 0, 0, 18317131842286401771, 4738449831202961225, 0, 0, 0, 0, 0, 0, 0, 0, 0, -21712100063799, 0, -2398540519917225, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],8031571679899⟩

def v388 (x : Fin dimension → ℝ) : ℝ := v21 x*v385 x

theorem h388 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m388.Mem u ((D : ℝ)*v388 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h21 hu hx) (h385 hu hx) (by decide +kernel)

def m389 : Model dimension := ⟨-415217156553663351654273231,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1322028, 0, 0, 0, 0, 0, 0, -344542363615482922037, -240161897488730548112, 725728425752806753059, 0, 0, 0, 0, 0, 0, 40246297307618611, 0, 0, -17416789141369014, 0, -55322840022472, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],736931099608588⟩

def v389 (x : Fin dimension → ℝ) : ℝ := v162 x*v386 x

theorem h389 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m389.Mem u ((D : ℝ)*v389 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h162 hu hx) (h386 hu hx) (by decide +kernel)

def m390 : Model dimension := ⟨325801522717381580384608804,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1037335, 0, 0, 0, 0, 0, 0, 145679779429968007065, 185316891910981900806, -469613982346664371555, 0, 0, 0, 0, 0, 0, -31579391023703863, -8652246840782510, 0, 0, 0, 0, -14381585945019031, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],638794766463842⟩

def v390 (x : Fin dimension → ℝ) : ℝ := v162 x*v387 x

theorem h390 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m390.Mem u ((D : ℝ)*v390 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h162 hu hx) (h387 hu hx) (by decide +kernel)

def m391 : Model dimension := ⟨-69891124555129004830563633,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -222528, 0, 0, 0, 0, 0, 0, -3737828460129101839, -25718563047523343239, 76282610395800795138, 0, 0, 0, 0, 0, 0, 6774428593838672, 0, -64313218355377, 0, -7104695526383117, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],193883322874051⟩

def v391 (x : Fin dimension → ℝ) : ℝ := v162 x*v388 x

theorem h391 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m391.Mem u ((D : ℝ)*v391 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h162 hu hx) (h388 hu hx) (by decide +kernel)

def m392 : Model dimension := ⟨5632481174522046991132334,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2279, 0, 0, 0, 0, 0, 0, -1187580696106432121, -814062386691150146, -749992808286379005, 0, 0, 0, 0, 0, -61863075044190, 138722348307882, 0, 0, 235633070746087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],614607501⟩

def v392 (x : Fin dimension → ℝ) : ℝ := v368 x*v367 x

theorem h392 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m392.Mem u ((D : ℝ)*v392 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h368 hu hx) (h367 hu hx) (by decide +kernel)

def m393 : Model dimension := ⟨-35674089315263512678893577,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 14434, 0, 0, 0, 0, 0, 0, 7521704646545702156, 5155975384770103087, 16426920451219520559, 0, 0, 0, 0, 0, 391818240676242, -878616952320025, 0, 0, -1492414257760749, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5709233803738⟩

def v393 (x : Fin dimension → ℝ) : ℝ := v392 x*v69 x

theorem h393 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m393.Mem u ((D : ℝ)*v393 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h392 hu hx) (h69 hu hx) (by decide +kernel)

def m394 : Model dimension := ⟨603810662396749847748250,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 646, 0, 0, 0, 0, 0, 0, 336578746471479667, -126021780637305372, -442713604322191579, 0, 0, 0, 0, -26210412656882, 0, -39316060166797, 0, 0, 0, 0, -30176005107466, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],208417130⟩

def v394 (x : Fin dimension → ℝ) : ℝ := v81 x*v366 x

theorem h394 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m394.Mem u ((D : ℝ)*v394 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h81 hu hx) (h366 hu hx) (by decide +kernel)

def m395 : Model dimension := ⟨-362420522822361407802740,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -388, 0, 0, 0, 0, 0, 0, -202022012633716110, 727991507176720784, 265726503242159976, 0, 0, 0, 0, 15732069753110, 0, 23598369436549, 0, 0, 0, 0, 18112306106566, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],978319993296⟩

def v395 (x : Fin dimension → ℝ) : ℝ := v394 x*v68 x

theorem h395 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m395.Mem u ((D : ℝ)*v395 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h394 hu hx) (h68 hu hx) (by decide +kernel)

def m396 : Model dimension := ⟨362420522822361407802740,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 388, 0, 0, 0, 0, 0, 0, 202022012633716110, -727991507176720784, -265726503242159976, 0, 0, 0, 0, -15732069753110, 0, -23598369436549, 0, 0, 0, 0, -18112306106566, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],978319993296⟩

def v396 (x : Fin dimension → ℝ) : ℝ := -(v395 x)

theorem h396 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m396.Mem u ((D : ℝ)*v396 x) := by simpa only [v396,mul_add,mul_neg] using (round_mem (b := m396) hu (neg_mem (h395 hu hx)) (by decide +kernel))

def m397 : Model dimension := ⟨-35311668792441151271090837,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 14822, 0, 0, 0, 0, 0, 0, 7723726659179418266, 4427983877593382303, 16161193947977360583, 0, 0, 0, 0, -15732069753110, 391818240676242, -902215321756574, 0, 0, -1492414257760749, 0, -18112306106566, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],6687553797034⟩

def v397 (x : Fin dimension → ℝ) : ℝ := v393 x+v396 x

theorem h397 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m397.Mem u ((D : ℝ)*v397 x) := by simpa only [v397,mul_add,mul_neg] using (round_mem (b := m397) hu (add_mem (h393 hu hx) (h396 hu hx)) (by decide +kernel))

def m398 : Model dimension := ⟨-3571254239029879182092533,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1080, 0, 0, 0, 0, 0, 0, 2310295330417232017, 386056179850334975, -740784912917037337, 0, 0, 0, 54602649608193, 0, 0, -65786874228752, 203780477913285, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],495920881⟩

def v398 (x : Fin dimension → ℝ) : ℝ := v374 x*v365 x

theorem h398 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m398.Mem u ((D : ℝ)*v398 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h374 hu hx) (h365 hu hx) (by decide +kernel)

def m399 : Model dimension := ⟨13692211720772039568647286,![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4141, 0, 0, 0, 0, 0, 0, -14486365031552932191, -1480141876445948997, 2840174120442644632, 0, 0, 0, -209346909771846, 0, 0, 252227298897814, -781295662922828, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],5419706173848⟩

def v399 (x : Fin dimension → ℝ) : ℝ := v398 x*v67 x

theorem h399 {x u : Fin dimension → ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : ∀ i, (seed i).Mem u (x i)) : m399.Mem u ((D : ℝ)*v399 x) := by exact scaled_mul_mem (d := D) (by decide +kernel) hu (h398 hu hx) (h67 hu hx) (by decide +kernel)

end ABCFlow.KAM.CoreIIAffineScaled

