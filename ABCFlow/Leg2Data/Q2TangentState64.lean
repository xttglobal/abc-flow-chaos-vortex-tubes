/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-2390771211 : ℚ) / 288230376151711744, (9563086753 : ℚ) / 1152921504606846976⟩, ⟨(-4002669587 : ℚ) / 576460752303423488, (8005339175 : ℚ) / 1152921504606846976⟩, ⟨(-1896623855 : ℚ) / 288230376151711744, (7586495423 : ℚ) / 1152921504606846976⟩], ![⟨(-101580302359 : ℚ) / 576460752303423488, (203160604631 : ℚ) / 1152921504606846976⟩, ⟨(-35782036031 : ℚ) / 576460752303423488, (71564072061 : ℚ) / 1152921504606846976⟩, ⟨(-4212832623 : ℚ) / 72057594037927936, (16851330491 : ℚ) / 288230376151711744⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state64, box64⟩

end ABCFlow.Leg2Tangent.Q2
