/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState104
import ABCFlow.Leg2Data.Q0TangentState103
import ABCFlow.Leg2Trace.Q0Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-138488419084363 : ℚ) / 1152921504606846976, (-110144809939113 : ℚ) / 1152921504606846976⟩, ⟨(-91803212681783 : ℚ) / 144115188075855872, (-320969098783923 : ℚ) / 576460752303423488⟩, ⟨(-396981349366897 : ℚ) / 576460752303423488, (-699050901232289 : ℚ) / 1152921504606846976⟩], ![⟨(-212163310002867 : ℚ) / 576460752303423488, (-38314812918713 : ℚ) / 144115188075855872⟩, ⟨(-709855826376465 : ℚ) / 288230376151711744, (-2471463577147989 : ℚ) / 1152921504606846976⟩, ⟨(-2970738166536121 : ℚ) / 1152921504606846976, (-2599707592044199 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg2Trace.Q0.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
