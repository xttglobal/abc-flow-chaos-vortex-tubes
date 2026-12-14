/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState62
import ABCFlow.Leg6Data.Q3TangentState61
import ABCFlow.Leg6Trace.Q3Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(-100283483054735 : ℚ) / 1152921504606846976, (-43689703340339 : ℚ) / 576460752303423488⟩, ⟨(-132422747096391 : ℚ) / 1152921504606846976, (-119194468307717 : ℚ) / 1152921504606846976⟩, ⟨(47257908288713 : ℚ) / 576460752303423488, (104530805913471 : ℚ) / 1152921504606846976⟩], ![⟨(-427990145619387 : ℚ) / 576460752303423488, (-365069647215167 : ℚ) / 576460752303423488⟩, ⟨(-1308823805055471 : ℚ) / 1152921504606846976, (-292103276408345 : ℚ) / 288230376151711744⟩, ⟨(1012867527164359 : ℚ) / 1152921504606846976, (274271437905139 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg6Trace.Q3.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
