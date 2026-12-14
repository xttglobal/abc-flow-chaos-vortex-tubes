/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState20
import ABCFlow.Leg4Data.Q3TangentState19
import ABCFlow.Leg4Trace.Q3Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(448255090863 : ℚ) / 288230376151711744, (15933664117 : ℚ) / 9007199254740992⟩, ⟨(-298029679047 : ℚ) / 1152921504606846976, (-262813147591 : ℚ) / 1152921504606846976⟩, ⟨(1973553220711 : ℚ) / 1152921504606846976, (2163305116233 : ℚ) / 1152921504606846976⟩], ![⟨(-86696750472791 : ℚ) / 1152921504606846976, (-73962049059575 : ℚ) / 1152921504606846976⟩, ⟨(-513686980401211 : ℚ) / 1152921504606846976, (-242971086923477 : ℚ) / 576460752303423488⟩, ⟨(-481587706662613 : ℚ) / 1152921504606846976, (-454187242248017 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg4Trace.Q3.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
