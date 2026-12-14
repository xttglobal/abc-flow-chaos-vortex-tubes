/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState126
import ABCFlow.Leg4Data.Q0TangentState125
import ABCFlow.Leg4Trace.Q0Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(392886872772959 : ℚ) / 1152921504606846976, (465767974508155 : ℚ) / 1152921504606846976⟩, ⟨(126448304314017 : ℚ) / 576460752303423488, (328603378329449 : ℚ) / 1152921504606846976⟩, ⟨(-554477980425007 : ℚ) / 1152921504606846976, (-482362394563015 : ℚ) / 1152921504606846976⟩], ![⟨(397313679140433 : ℚ) / 288230376151711744, (239284199552033 : ℚ) / 144115188075855872⟩, ⟨(1107004353093539 : ℚ) / 1152921504606846976, (359331036597897 : ℚ) / 288230376151711744⟩, ⟨(-2266313287415409 : ℚ) / 1152921504606846976, (-481650481314347 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg4Trace.Q0.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
