/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState60
import ABCFlow.Leg4Data.Q1TangentState59
import ABCFlow.Leg4Trace.Q1Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(543321111981295 : ℚ) / 1152921504606846976, (301597149517887 : ℚ) / 576460752303423488⟩, ⟨(-541823052291279 : ℚ) / 1152921504606846976, (-481894907221905 : ℚ) / 1152921504606846976⟩, ⟨(427359663964195 : ℚ) / 1152921504606846976, (476295552598965 : ℚ) / 1152921504606846976⟩], ![⟨(2938084796703917 : ℚ) / 1152921504606846976, (1638026686092985 : ℚ) / 576460752303423488⟩, ⟨(-836090538974051 : ℚ) / 288230376151711744, (-3010792390835435 : ℚ) / 1152921504606846976⟩, ⟨(578985774495873 : ℚ) / 288230376151711744, (1319098089833789 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg4Trace.Q1.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
