/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState163
import ABCFlow.Leg6Data.Q3TangentState162
import ABCFlow.Leg6Trace.Q3Step162

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step162 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step162
  inputBox := box162
  outputBox := box163
  tubeBox := ![![⟨(268380506542579 : ℚ) / 1152921504606846976, (158497285713825 : ℚ) / 576460752303423488⟩, ⟨(693116791919471 : ℚ) / 576460752303423488, (1560959348914403 : ℚ) / 1152921504606846976⟩, ⟨(186216119897229 : ℚ) / 144115188075855872, (834240565878709 : ℚ) / 576460752303423488⟩], ![⟨(-305101253258981 : ℚ) / 576460752303423488, (-227967692180983 : ℚ) / 576460752303423488⟩, ⟨(-1984690590432663 : ℚ) / 576460752303423488, (-1741449080578975 : ℚ) / 576460752303423488⟩, ⟨(-3988191220498603 : ℚ) / 1152921504606846976, (-3496769514319589 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step162_accepted : step162.check = true := by
  apply step162.check_of_parts ABCFlow.Leg6Trace.Q3.step162_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
