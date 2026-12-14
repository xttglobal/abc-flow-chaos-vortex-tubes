/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState100
import ABCFlow.N0ReturnData.Q1TangentState99
import ABCFlow.N0ReturnTrace.Q1Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-30412065529059 : ℚ) / 144115188075855872, (-224223830789513 : ℚ) / 1152921504606846976⟩, ⟨(-1135895596760601 : ℚ) / 1152921504606846976, (-526790458884341 : ℚ) / 576460752303423488⟩, ⟨(-299311089379507 : ℚ) / 288230376151711744, (-1118859559193241 : ℚ) / 1152921504606846976⟩], ![⟨(-199916220162475 : ℚ) / 288230376151711744, (-713409392145869 : ℚ) / 1152921504606846976⟩, ⟨(-4094074563473083 : ℚ) / 1152921504606846976, (-3778900688988009 : ℚ) / 1152921504606846976⟩, ⟨(-4192407974409415 : ℚ) / 1152921504606846976, (-3895538169116509 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.N0ReturnTrace.Q1.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
