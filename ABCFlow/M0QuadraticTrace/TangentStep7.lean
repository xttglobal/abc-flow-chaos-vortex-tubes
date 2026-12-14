/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep6
import ABCFlow.M0QuadraticTrace.Step7

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-113369 : ℚ) / 144115188075855872, (906953 : ℚ) / 1152921504606846976⟩, ⟨(-28231 : ℚ) / 36028797018963968, (451697 : ℚ) / 576460752303423488⟩, ⟨(-653937 : ℚ) / 1152921504606846976, (40871 : ℚ) / 72057594037927936⟩], ![⟨(-246760867 : ℚ) / 1152921504606846976, (246760867 : ℚ) / 1152921504606846976⟩, ⟨(-61739813 : ℚ) / 288230376151711744, (123479627 : ℚ) / 576460752303423488⟩, ⟨(-44769975 : ℚ) / 288230376151711744, (179079899 : ℚ) / 1152921504606846976⟩]]

def state8 : QuadraticTangentState := ⟨M0QuadraticTrace.state8, box8⟩

def step7 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(193444990025 : ℚ) / 1152921504606846976, (339278704777 : ℚ) / 1152921504606846976⟩, ⟨(1473940763097 : ℚ) / 1152921504606846976, (792515615755 : ℚ) / 576460752303423488⟩, ⟨(-1066260392303 : ℚ) / 1152921504606846976, (-248787066515 : ℚ) / 288230376151711744⟩], ![⟨(77407216214157 : ℚ) / 288230376151711744, (331186933001363 : ℚ) / 1152921504606846976⟩, ⟨(127064119755543 : ℚ) / 1152921504606846976, (10500535785663 : ℚ) / 72057594037927936⟩, ⟨(63786769954611 : ℚ) / 576460752303423488, (154942358792285 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts M0QuadraticTrace.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
