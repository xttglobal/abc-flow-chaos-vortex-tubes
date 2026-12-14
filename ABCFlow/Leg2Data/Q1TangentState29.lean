/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-1772011 : ℚ) / 576460752303423488, (3544011 : ℚ) / 1152921504606846976⟩, ⟨(-627983 : ℚ) / 288230376151711744, (2511917 : ℚ) / 1152921504606846976⟩, ⟨(-291689 : ℚ) / 576460752303423488, (583377 : ℚ) / 1152921504606846976⟩], ![⟨(-49063195 : ℚ) / 72057594037927936, (392505555 : ℚ) / 576460752303423488⟩, ⟨(-133866167 : ℚ) / 288230376151711744, (535464665 : ℚ) / 1152921504606846976⟩, ⟨(-48605247 : ℚ) / 576460752303423488, (48605247 : ℚ) / 576460752303423488⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state29, box29⟩

end ABCFlow.Leg2Tangent.Q1
