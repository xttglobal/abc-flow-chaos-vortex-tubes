/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState72
import ABCFlow.N0ReturnData.Q0TangentState71
import ABCFlow.N0ReturnTrace.Q0Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(138957416769461 : ℚ) / 576460752303423488, (19944791463445 : ℚ) / 72057594037927936⟩, ⟨(-312379642201361 : ℚ) / 1152921504606846976, (-68525634839265 : ℚ) / 288230376151711744⟩, ⟨(25808694747181 : ℚ) / 576460752303423488, (103444170595911 : ℚ) / 1152921504606846976⟩], ![⟨(1297761806431255 : ℚ) / 1152921504606846976, (773236739769509 : ℚ) / 576460752303423488⟩, ⟨(-904208646974147 : ℚ) / 576460752303423488, (-779206915538605 : ℚ) / 576460752303423488⟩, ⟨(697088852379975 : ℚ) / 1152921504606846976, (483190145673797 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.N0ReturnTrace.Q0.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
