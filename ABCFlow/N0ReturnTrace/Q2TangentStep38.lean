/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState39
import ABCFlow.N0ReturnData.Q2TangentState38
import ABCFlow.N0ReturnTrace.Q2Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(876968167345 : ℚ) / 36028797018963968, (32621828876487 : ℚ) / 1152921504606846976⟩, ⟨(-17668233273313 : ℚ) / 1152921504606846976, (-14524706970565 : ℚ) / 1152921504606846976⟩, ⟨(9699008643071 : ℚ) / 576460752303423488, (22406506986971 : ℚ) / 1152921504606846976⟩], ![⟨(63027110149911 : ℚ) / 576460752303423488, (151682365464747 : ℚ) / 1152921504606846976⟩, ⟨(-403001675791819 : ℚ) / 576460752303423488, (-802598101750053 : ℚ) / 1152921504606846976⟩, ⟨(-606776805799541 : ℚ) / 1152921504606846976, (-573527434184361 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.N0ReturnTrace.Q2.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
