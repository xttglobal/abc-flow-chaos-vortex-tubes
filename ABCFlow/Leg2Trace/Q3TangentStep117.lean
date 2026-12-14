/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState118
import ABCFlow.Leg2Data.Q3TangentState117
import ABCFlow.Leg2Trace.Q3Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(16404716257625 : ℚ) / 144115188075855872, (156950796335169 : ℚ) / 1152921504606846976⟩, ⟨(-105512728271 : ℚ) / 2251799813685248, (-1988755157437 : ℚ) / 144115188075855872⟩, ⟨(-269698501768433 : ℚ) / 1152921504606846976, (-256986542288467 : ℚ) / 1152921504606846976⟩], ![⟨(160899124325607 : ℚ) / 288230376151711744, (768317238854545 : ℚ) / 1152921504606846976⟩, ⟨(-65088000450527 : ℚ) / 576460752303423488, (49006056649235 : ℚ) / 1152921504606846976⟩, ⟨(-1180726699782857 : ℚ) / 1152921504606846976, (-1093090002352133 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg2Trace.Q3.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
