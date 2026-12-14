/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState28
import ABCFlow.N0ReturnData.Q2TangentState27
import ABCFlow.N0ReturnTrace.Q2Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(755331008875 : ℚ) / 144115188075855872, (6885526281901 : ℚ) / 1152921504606846976⟩, ⟨(-400646363451 : ℚ) / 288230376151711744, (-618687758393 : ℚ) / 576460752303423488⟩, ⟨(5246034267803 : ℚ) / 1152921504606846976, (5813874384915 : ℚ) / 1152921504606846976⟩], ![⟨(-89987581187 : ℚ) / 9007199254740992, (-3611633646701 : ℚ) / 1152921504606846976⟩, ⟨(-356819969714255 : ℚ) / 576460752303423488, (-86381774826937 : ℚ) / 144115188075855872⟩, ⟨(-660499620941217 : ℚ) / 1152921504606846976, (-320716962792343 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.N0ReturnTrace.Q2.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
