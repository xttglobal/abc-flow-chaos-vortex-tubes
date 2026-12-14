/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState42
import ABCFlow.N0ReturnData.Q0TangentState41
import ABCFlow.N0ReturnTrace.Q0Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(691263822275 : ℚ) / 18014398509481984, (51636906007303 : ℚ) / 1152921504606846976⟩, ⟨(-15686937976317 : ℚ) / 576460752303423488, (-25945352220063 : ℚ) / 1152921504606846976⟩, ⟨(30244096810411 : ℚ) / 1152921504606846976, (35347467078711 : ℚ) / 1152921504606846976⟩], ![⟨(53489994408339 : ℚ) / 288230376151711744, (63723416808399 : ℚ) / 288230376151711744⟩, ⟨(-823388961761947 : ℚ) / 1152921504606846976, (-6351613839563 : ℚ) / 9007199254740992⟩, ⟨(-489224225104415 : ℚ) / 1152921504606846976, (-218300893887785 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.N0ReturnTrace.Q0.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
