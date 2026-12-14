/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState7
import ABCFlow.Leg6Data.Q3TangentState6
import ABCFlow.Leg6Trace.Q3Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-6839116331611 : ℚ) / 576460752303423488, (-6636624319505 : ℚ) / 576460752303423488⟩, ⟨(-4519368869365 : ℚ) / 576460752303423488, (-7836702593305 : ℚ) / 1152921504606846976⟩, ⟨(668459129933 : ℚ) / 576460752303423488, (183098411605 : ℚ) / 144115188075855872⟩], ![⟨(-2884875804979 : ℚ) / 144115188075855872, (-17524286949509 : ℚ) / 1152921504606846976⟩, ⟨(56110261876973 : ℚ) / 576460752303423488, (116781906072331 : ℚ) / 1152921504606846976⟩, ⟨(10165383905911 : ℚ) / 144115188075855872, (96855690137173 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg6Trace.Q3.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
