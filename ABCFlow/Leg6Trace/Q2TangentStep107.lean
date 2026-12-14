/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState108
import ABCFlow.Leg6Data.Q2TangentState107
import ABCFlow.Leg6Trace.Q2Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-42269975620151 : ℚ) / 288230376151711744, (-144087795333787 : ℚ) / 1152921504606846976⟩, ⟨(50006411031777 : ℚ) / 1152921504606846976, (9006325402821 : ℚ) / 144115188075855872⟩, ⟨(-157553509883529 : ℚ) / 1152921504606846976, (-71004233101627 : ℚ) / 576460752303423488⟩], ![⟨(298307706459583 : ℚ) / 576460752303423488, (709030173318265 : ℚ) / 1152921504606846976⟩, ⟨(-1268678784437815 : ℚ) / 1152921504606846976, (-301276169254435 : ℚ) / 288230376151711744⟩, ⟨(-141045387817941 : ℚ) / 576460752303423488, (-151351033280963 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg6Trace.Q2.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
