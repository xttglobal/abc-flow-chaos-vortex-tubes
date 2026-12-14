/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState97
import ABCFlow.Leg7Data.Q3TangentState96
import ABCFlow.Leg7Trace.Q3Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-137591270437973 : ℚ) / 576460752303423488, (-121088962852817 : ℚ) / 576460752303423488⟩, ⟨(-1374367782913761 : ℚ) / 1152921504606846976, (-1286575846283515 : ℚ) / 1152921504606846976⟩, ⟨(-1419842564991455 : ℚ) / 1152921504606846976, (-1328577068345801 : ℚ) / 1152921504606846976⟩], ![⟨(-238789563337763 : ℚ) / 288230376151711744, (-850035611193741 : ℚ) / 1152921504606846976⟩, ⟨(-4926396894603581 : ℚ) / 1152921504606846976, (-4589160981932209 : ℚ) / 1152921504606846976⟩, ⟨(-2464834151527133 : ℚ) / 576460752303423488, (-4570981168372473 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg7Trace.Q3.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
