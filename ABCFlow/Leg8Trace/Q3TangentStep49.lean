/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState50
import ABCFlow.Leg8Data.Q3TangentState49
import ABCFlow.Leg8Trace.Q3Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(81954895503093 : ℚ) / 576460752303423488, (192127463221303 : ℚ) / 1152921504606846976⟩, ⟨(-72202600008361 : ℚ) / 576460752303423488, (-60211178390791 : ℚ) / 576460752303423488⟩, ⟨(117790022283753 : ℚ) / 1152921504606846976, (139443994889983 : ℚ) / 1152921504606846976⟩], ![⟨(820852252120091 : ℚ) / 1152921504606846976, (484971389190099 : ℚ) / 576460752303423488⟩, ⟨(-1243559900039105 : ℚ) / 1152921504606846976, (-1134779513585889 : ℚ) / 1152921504606846976⟩, ⟨(24121923435699 : ℚ) / 144115188075855872, (21503584133487 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg8Trace.Q3.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
