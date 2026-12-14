/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State166
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box166 : Fin 2 → JetChecker.Box := ![![⟨(-151766740117 : ℚ) / 72057594037927936, (75883369991 : ℚ) / 36028797018963968⟩, ⟨(-63642950269 : ℚ) / 72057594037927936, (1018287204315 : ℚ) / 1152921504606846976⟩, ⟨(-443518754703 : ℚ) / 1152921504606846976, (443518754707 : ℚ) / 1152921504606846976⟩], ![⟨(-23752833800873 : ℚ) / 1152921504606846976, (5938208450097 : ℚ) / 288230376151711744⟩, ⟨(-2744112532879 : ℚ) / 576460752303423488, (5488225065741 : ℚ) / 1152921504606846976⟩, ⟨(-1101322423323 : ℚ) / 576460752303423488, (550661211661 : ℚ) / 288230376151711744⟩]]

def state166 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state166, box166⟩

end ABCFlow.Leg6Tangent.Q3
