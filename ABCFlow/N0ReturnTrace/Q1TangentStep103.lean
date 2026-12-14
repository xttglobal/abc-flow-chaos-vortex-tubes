/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState104
import ABCFlow.N0ReturnData.Q1TangentState103
import ABCFlow.N0ReturnTrace.Q1Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-74360599288071 : ℚ) / 576460752303423488, (-29548002988475 : ℚ) / 288230376151711744⟩, ⟨(-394226879640483 : ℚ) / 576460752303423488, (-172228949739285 : ℚ) / 288230376151711744⟩, ⟨(-852400522173907 : ℚ) / 1152921504606846976, (-750236453892819 : ℚ) / 1152921504606846976⟩], ![⟨(-213513415960703 : ℚ) / 576460752303423488, (-77034419338295 : ℚ) / 288230376151711744⟩, ⟨(-1427288537791557 : ℚ) / 576460752303423488, (-2483683655609381 : ℚ) / 1152921504606846976⟩, ⟨(-1493442389131079 : ℚ) / 576460752303423488, (-1306402322637875 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.N0ReturnTrace.Q1.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
