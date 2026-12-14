/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState65
import ABCFlow.N0ReturnData.Q0TangentState64
import ABCFlow.N0ReturnTrace.Q0Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(608085480648999 : ℚ) / 1152921504606846976, (163588132290029 : ℚ) / 288230376151711744⟩, ⟨(-620530895545965 : ℚ) / 1152921504606846976, (-145156237524029 : ℚ) / 288230376151711744⟩, ⟨(108684046252439 : ℚ) / 288230376151711744, (120821323676009 : ℚ) / 288230376151711744⟩], ![⟨(3255414491241839 : ℚ) / 1152921504606846976, (1769990661823395 : ℚ) / 576460752303423488⟩, ⟨(-469758934194079 : ℚ) / 144115188075855872, (-437140353381429 : ℚ) / 144115188075855872⟩, ⟨(2678233148184285 : ℚ) / 1152921504606846976, (2924721829887457 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.N0ReturnTrace.Q0.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
