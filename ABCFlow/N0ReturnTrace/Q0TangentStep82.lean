/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState83
import ABCFlow.N0ReturnData.Q0TangentState82
import ABCFlow.N0ReturnTrace.Q0Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(98280250618977 : ℚ) / 1152921504606846976, (56045787906245 : ℚ) / 576460752303423488⟩, ⟨(-37601898790605 : ℚ) / 144115188075855872, (-271462913645361 : ℚ) / 1152921504606846976⟩, ⟨(-340247829775393 : ℚ) / 1152921504606846976, (-300957800051021 : ℚ) / 1152921504606846976⟩], ![⟨(71362605363411 : ℚ) / 288230376151711744, (173908537070131 : ℚ) / 576460752303423488⟩, ⟨(-1207427936376807 : ℚ) / 1152921504606846976, (-278268227865299 : ℚ) / 288230376151711744⟩, ⟨(-520073501524485 : ℚ) / 576460752303423488, (-882249661646759 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.N0ReturnTrace.Q0.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
