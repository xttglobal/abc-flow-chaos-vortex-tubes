/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState62
import ABCFlow.Leg4Data.Q1TangentState61
import ABCFlow.Leg4Trace.Q1Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(636515026578675 : ℚ) / 1152921504606846976, (684074177440341 : ℚ) / 1152921504606846976⟩, ⟨(-315963335720729 : ℚ) / 576460752303423488, (-580698356259077 : ℚ) / 1152921504606846976⟩, ⟨(250881838940303 : ℚ) / 576460752303423488, (269942237310507 : ℚ) / 576460752303423488⟩], ![⟨(1722020668335551 : ℚ) / 576460752303423488, (1856430335556727 : ℚ) / 576460752303423488⟩, ⟨(-3824442920464617 : ℚ) / 1152921504606846976, (-3539533429316235 : ℚ) / 1152921504606846976⟩, ⟨(704135318578655 : ℚ) / 288230376151711744, (3080668992716347 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg4Trace.Q1.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
