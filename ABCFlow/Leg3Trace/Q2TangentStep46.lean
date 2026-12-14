/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState47
import ABCFlow.Leg3Data.Q2TangentState46
import ABCFlow.Leg3Trace.Q2Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(83575059768279 : ℚ) / 1152921504606846976, (97971576378237 : ℚ) / 1152921504606846976⟩, ⟨(-68756861457005 : ℚ) / 1152921504606846976, (-57153701783073 : ℚ) / 1152921504606846976⟩, ⟨(14635675411993 : ℚ) / 288230376151711744, (34617720287445 : ℚ) / 576460752303423488⟩], ![⟨(491021137330875 : ℚ) / 1152921504606846976, (581777601208883 : ℚ) / 1152921504606846976⟩, ⟨(-15172085364653 : ℚ) / 18014398509481984, (-3589636893351 : ℚ) / 4503599627370496⟩, ⟨(-150111304696149 : ℚ) / 1152921504606846976, (-6266213382947 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg3Trace.Q2.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
