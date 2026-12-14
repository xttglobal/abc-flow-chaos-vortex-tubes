/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RectangleTrace
import ABCFlow.M0QuadraticTrace.Step0

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨M0QuadraticTrace.state0, box0⟩

theorem initial_represents {v : Plane} (hv : v ∈ HSet.square) (j : Fin 2) :
    state0.Represents v ((Geometry.rectangles 4).chart v) j
      ((Geometry.rectangles 4).chartDerivative (HSet.coordinateDirection j)) :=
  RectangleSources.initial_represents 4 hv j

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-62015 : ℚ) / 1152921504606846976, (62015 : ℚ) / 1152921504606846976⟩, ⟨(-66391 : ℚ) / 1152921504606846976, (33195 : ℚ) / 576460752303423488⟩, ⟨(-61215 : ℚ) / 1152921504606846976, (1913 : ℚ) / 36028797018963968⟩], ![⟨(-15890193 : ℚ) / 1152921504606846976, (993137 : ℚ) / 72057594037927936⟩, ⟨(-132901 : ℚ) / 9007199254740992, (17011329 : ℚ) / 1152921504606846976⟩, ⟨(-7842407 : ℚ) / 576460752303423488, (15684815 : ℚ) / 1152921504606846976⟩]]

def state1 : QuadraticTangentState := ⟨M0QuadraticTrace.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(360019641297 : ℚ) / 576460752303423488, (373637375571 : ℚ) / 576460752303423488⟩, ⟨(1437210544953 : ℚ) / 1152921504606846976, (1529777676687 : ℚ) / 1152921504606846976⟩, ⟨(-197767352943 : ℚ) / 1152921504606846976, (2141355257 : ℚ) / 1152921504606846976⟩], ![⟨(368459803349817 : ℚ) / 1152921504606846976, (185895205699095 : ℚ) / 576460752303423488⟩, ⟨(-1490520067691 : ℚ) / 9007199254740992, (-144902079587009 : ℚ) / 1152921504606846976⟩, ⟨(-209632964677 : ℚ) / 1152921504606846976, (14143705760081 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts M0QuadraticTrace.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
