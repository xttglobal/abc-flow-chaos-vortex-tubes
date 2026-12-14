/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-485793 : ℚ) / 1152921504606846976, (485787 : ℚ) / 1152921504606846976⟩, ⟨(-366213 : ℚ) / 1152921504606846976, (366217 : ℚ) / 1152921504606846976⟩, ⟨(-56243 : ℚ) / 576460752303423488, (112487 : ℚ) / 1152921504606846976⟩], ![⟨(-106777661 : ℚ) / 1152921504606846976, (106777659 : ℚ) / 1152921504606846976⟩, ⟨(-80561931 : ℚ) / 1152921504606846976, (20140483 : ℚ) / 288230376151711744⟩, ⟨(-12262275 : ℚ) / 576460752303423488, (6131137 : ℚ) / 288230376151711744⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state17, box17⟩

end ABCFlow.Leg8Tangent.Q3
