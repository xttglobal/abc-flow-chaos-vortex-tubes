/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-75407 : ℚ) / 1152921504606846976, (75407 : ℚ) / 1152921504606846976⟩, ⟨(-37625 : ℚ) / 576460752303423488, (75255 : ℚ) / 1152921504606846976⟩, ⟨(-54137 : ℚ) / 1152921504606846976, (54135 : ℚ) / 1152921504606846976⟩], ![⟨(-4101901 : ℚ) / 288230376151711744, (8203803 : ℚ) / 576460752303423488⟩, ⟨(-16459067 : ℚ) / 1152921504606846976, (16459069 : ℚ) / 1152921504606846976⟩, ⟨(-11864483 : ℚ) / 1152921504606846976, (11864481 : ℚ) / 1152921504606846976⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state8, box8⟩

end ABCFlow.Leg8Tangent.Q3
