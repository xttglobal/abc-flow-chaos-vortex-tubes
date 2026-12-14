/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState65
import ABCFlow.Leg2Data.Q3TangentState64
import ABCFlow.Leg2Trace.Q3Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(569586920724871 : ℚ) / 1152921504606846976, (612409006487405 : ℚ) / 1152921504606846976⟩, ⟨(-290326552998039 : ℚ) / 576460752303423488, (-543807688177975 : ℚ) / 1152921504606846976⟩, ⟨(407871461346785 : ℚ) / 1152921504606846976, (113205495349031 : ℚ) / 288230376151711744⟩], ![⟨(3296871386606845 : ℚ) / 1152921504606846976, (3581566477573559 : ℚ) / 1152921504606846976⟩, ⟨(-1898788433454013 : ℚ) / 576460752303423488, (-3537082642791621 : ℚ) / 1152921504606846976⟩, ⟨(2710787079780181 : ℚ) / 1152921504606846976, (1478674417024595 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg2Trace.Q3.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
