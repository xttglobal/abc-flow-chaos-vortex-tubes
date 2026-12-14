/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState28
import ABCFlow.N0ReturnData.Q0TangentState27
import ABCFlow.N0ReturnTrace.Q0Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(3022815031525 : ℚ) / 576460752303423488, (430572248467 : ℚ) / 72057594037927936⟩, ⟨(-1604813142755 : ℚ) / 1152921504606846976, (-619515458647 : ℚ) / 576460752303423488⟩, ⟨(2624133265245 : ℚ) / 576460752303423488, (5816479048577 : ℚ) / 1152921504606846976⟩], ![⟨(-11678722226159 : ℚ) / 1152921504606846976, (-3791126417709 : ℚ) / 1152921504606846976⟩, ⟨(-356483825183347 : ℚ) / 576460752303423488, (-690453545982783 : ℚ) / 1152921504606846976⟩, ⟨(-659964300670961 : ℚ) / 1152921504606846976, (-640948450685119 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.N0ReturnTrace.Q0.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
