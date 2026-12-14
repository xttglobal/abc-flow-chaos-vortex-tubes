/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState91
import ABCFlow.Leg2Data.Q3TangentState90
import ABCFlow.Leg2Trace.Q3Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-42722119605585 : ℚ) / 576460752303423488, (-13281727888709 : ℚ) / 288230376151711744⟩, ⟨(-753862897105417 : ℚ) / 1152921504606846976, (-666283633996283 : ℚ) / 1152921504606846976⟩, ⟨(-788878696971463 : ℚ) / 1152921504606846976, (-705371191086005 : ℚ) / 1152921504606846976⟩], ![⟨(-381057546444409 : ℚ) / 1152921504606846976, (-132713950856713 : ℚ) / 576460752303423488⟩, ⟨(-2974201674718057 : ℚ) / 1152921504606846976, (-656885673312185 : ℚ) / 288230376151711744⟩, ⟨(-1464731979448609 : ℚ) / 576460752303423488, (-2587200432354071 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg2Trace.Q3.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
