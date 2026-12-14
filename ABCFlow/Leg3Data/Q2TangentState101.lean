/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-65337671219 : ℚ) / 144115188075855872, (130675341573 : ℚ) / 288230376151711744⟩, ⟨(-119019597819 : ℚ) / 1152921504606846976, (119019597811 : ℚ) / 1152921504606846976⟩, ⟨(-14382830577 : ℚ) / 288230376151711744, (14382830577 : ℚ) / 288230376151711744⟩], ![⟨(-4798951572435 : ℚ) / 1152921504606846976, (599868946601 : ℚ) / 144115188075855872⟩, ⟨(-953947369939 : ℚ) / 1152921504606846976, (476973684967 : ℚ) / 576460752303423488⟩, ⟨(-436746550873 : ℚ) / 1152921504606846976, (218373275437 : ℚ) / 576460752303423488⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state101, box101⟩

end ABCFlow.Leg3Tangent.Q2
