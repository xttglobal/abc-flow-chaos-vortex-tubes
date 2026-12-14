/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState111
import ABCFlow.N0ReturnData.Q3TangentState110
import ABCFlow.N0ReturnTrace.Q3Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(16650902268419 : ℚ) / 1152921504606846976, (36337584871041 : ℚ) / 1152921504606846976⟩, ⟨(-319930899491907 : ℚ) / 1152921504606846976, (-134923986988525 : ℚ) / 576460752303423488⟩, ⟨(-385137133329143 : ℚ) / 1152921504606846976, (-170354483240859 : ℚ) / 576460752303423488⟩], ![⟨(21567837923231 : ℚ) / 144115188075855872, (122732980219491 : ℚ) / 576460752303423488⟩, ⟨(-1165161405276813 : ℚ) / 1152921504606846976, (-242391797588363 : ℚ) / 288230376151711744⟩, ⟨(-347232484103281 : ℚ) / 288230376151711744, (-1229886292907989 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.N0ReturnTrace.Q3.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
