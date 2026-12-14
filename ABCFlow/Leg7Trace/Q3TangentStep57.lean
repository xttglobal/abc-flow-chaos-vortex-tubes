/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState58
import ABCFlow.Leg7Data.Q3TangentState57
import ABCFlow.Leg7Trace.Q3Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(247816149452539 : ℚ) / 576460752303423488, (281598212154017 : ℚ) / 576460752303423488⟩, ⟨(-121482001523897 : ℚ) / 288230376151711744, (-420128636405397 : ℚ) / 1152921504606846976⟩, ⟨(47238690301403 : ℚ) / 144115188075855872, (215972568978353 : ℚ) / 576460752303423488⟩], ![⟨(2654566064371299 : ℚ) / 1152921504606846976, (3030848013467947 : ℚ) / 1152921504606846976⟩, ⟨(-3098055607342687 : ℚ) / 1152921504606846976, (-2737866565954091 : ℚ) / 1152921504606846976⟩, ⟨(1910902788413533 : ℚ) / 1152921504606846976, (2264059712790181 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg7Trace.Q3.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
