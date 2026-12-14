/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-465607986071 : ℚ) / 1152921504606846976, (232803992591 : ℚ) / 576460752303423488⟩, ⟨(-69446569067 : ℚ) / 1152921504606846976, (34723284527 : ℚ) / 576460752303423488⟩, ⟨(-41654769647 : ℚ) / 1152921504606846976, (41654769649 : ℚ) / 1152921504606846976⟩], ![⟨(-254217843239 : ℚ) / 72057594037927936, (4067485492459 : ℚ) / 1152921504606846976⟩, ⟨(-72167258495 : ℚ) / 144115188075855872, (577338067941 : ℚ) / 1152921504606846976⟩, ⟨(-86051165079 : ℚ) / 288230376151711744, (172102330163 : ℚ) / 576460752303423488⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state92, box92⟩

end ABCFlow.Leg2Tangent.Q0
