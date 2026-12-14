/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg4Trace.Q2Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-1009 : ℚ) / 288230376151711744, (4035 : ℚ) / 1152921504606846976⟩, ⟨(-4319 : ℚ) / 1152921504606846976, (2159 : ℚ) / 576460752303423488⟩, ⟨(-1991 : ℚ) / 576460752303423488, (1991 : ℚ) / 576460752303423488⟩], ![⟨(-1074013 : ℚ) / 1152921504606846976, (1074015 : ℚ) / 1152921504606846976⟩, ⟨(-1149661 : ℚ) / 1152921504606846976, (574831 : ℚ) / 576460752303423488⟩, ⟨(-530115 : ℚ) / 576460752303423488, (132529 : ℚ) / 144115188075855872⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-170763491641 : ℚ) / 288230376151711744, (-657400798341 : ℚ) / 1152921504606846976⟩, ⟨(-742524380911 : ℚ) / 576460752303423488, (-350104598961 : ℚ) / 288230376151711744⟩, ⟨(-996314171 : ℚ) / 576460752303423488, (191759705863 : ℚ) / 1152921504606846976⟩], ![⟨(-376303309699363 : ℚ) / 1152921504606846976, (-373272200160941 : ℚ) / 1152921504606846976⟩, ⟨(2106304646157 : ℚ) / 18014398509481984, (90628078391547 : ℚ) / 576460752303423488⟩, ⟨(-12763244721055 : ℚ) / 1152921504606846976, (90902134623 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg4Trace.Q2.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
