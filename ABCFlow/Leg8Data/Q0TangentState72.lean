/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-11968267977 : ℚ) / 576460752303423488, (23936535673 : ℚ) / 1152921504606846976⟩, ⟨(-18128360507 : ℚ) / 576460752303423488, (18128360505 : ℚ) / 576460752303423488⟩, ⟨(-27952468793 : ℚ) / 1152921504606846976, (13976234395 : ℚ) / 576460752303423488⟩], ![⟨(-226277240167 : ℚ) / 1152921504606846976, (226277241773 : ℚ) / 1152921504606846976⟩, ⟨(-16503359409 : ℚ) / 72057594037927936, (264053750557 : ℚ) / 1152921504606846976⟩, ⟨(-202275804557 : ℚ) / 1152921504606846976, (202275804557 : ℚ) / 1152921504606846976⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state72, box72⟩

end ABCFlow.Leg8Tangent.Q0
