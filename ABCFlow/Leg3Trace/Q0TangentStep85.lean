/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState86
import ABCFlow.Leg3Data.Q0TangentState85
import ABCFlow.Leg3Trace.Q0Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(44959499612169 : ℚ) / 1152921504606846976, (61984655303827 : ℚ) / 1152921504606846976⟩, ⟨(-371256182159051 : ℚ) / 1152921504606846976, (-81823505019715 : ℚ) / 288230376151711744⟩, ⟨(-208499619733227 : ℚ) / 576460752303423488, (-185654347629989 : ℚ) / 576460752303423488⟩], ![⟨(103754077192117 : ℚ) / 1152921504606846976, (22084077662337 : ℚ) / 144115188075855872⟩, ⟨(-1591445343072739 : ℚ) / 1152921504606846976, (-1417549329655911 : ℚ) / 1152921504606846976⟩, ⟨(-1530591802617187 : ℚ) / 1152921504606846976, (-1330709078908997 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg3Trace.Q0.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
