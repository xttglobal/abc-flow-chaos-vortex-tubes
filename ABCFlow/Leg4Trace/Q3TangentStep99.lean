/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState100
import ABCFlow.Leg4Data.Q3TangentState99
import ABCFlow.Leg4Trace.Q3Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-124502534457679 : ℚ) / 576460752303423488, (-930414690975 : ℚ) / 4503599627370496⟩, ⟨(-1233679376407003 : ℚ) / 1152921504606846976, (-1204068228051197 : ℚ) / 1152921504606846976⟩, ⟨(-640114766352103 : ℚ) / 576460752303423488, (-19652278057487 : ℚ) / 18014398509481984⟩], ![⟨(-406863523469291 : ℚ) / 576460752303423488, (-97945868399087 : ℚ) / 144115188075855872⟩, ⟨(-4309783451740375 : ℚ) / 1152921504606846976, (-1044201363063189 : ℚ) / 288230376151711744⟩, ⟨(-1090191701114541 : ℚ) / 288230376151711744, (-4250814738869933 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg4Trace.Q3.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
