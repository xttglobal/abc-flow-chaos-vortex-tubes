/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg3Trace.Q0Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-539 : ℚ) / 144115188075855872, (4313 : ℚ) / 1152921504606846976⟩, ⟨(-2307 : ℚ) / 576460752303423488, (4615 : ℚ) / 1152921504606846976⟩, ⟨(-4257 : ℚ) / 1152921504606846976, (4257 : ℚ) / 1152921504606846976⟩], ![⟨(-269811 : ℚ) / 288230376151711744, (1079243 : ℚ) / 1152921504606846976⟩, ⟨(-1155209 : ℚ) / 1152921504606846976, (144401 : ℚ) / 144115188075855872⟩, ⟨(-16647 : ℚ) / 18014398509481984, (1065409 : ℚ) / 1152921504606846976⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-361151227741 : ℚ) / 576460752303423488, (-695035923075 : ℚ) / 1152921504606846976⟩, ⟨(-395268809439 : ℚ) / 288230376151711744, (-1491584357599 : ℚ) / 1152921504606846976⟩, ⟨(-2115705213 : ℚ) / 1152921504606846976, (102078484965 : ℚ) / 576460752303423488⟩], ![⟨(-94197944535741 : ℚ) / 288230376151711744, (-46723478545757 : ℚ) / 144115188075855872⟩, ⟨(66842643615417 : ℚ) / 576460752303423488, (180197416752873 : ℚ) / 1152921504606846976⟩, ⟨(-98412862175 : ℚ) / 9007199254740992, (90159845309 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg3Trace.Q0.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
