/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-211668604417 : ℚ) / 576460752303423488, (52917151163 : ℚ) / 144115188075855872⟩, ⟨(-22424820443 : ℚ) / 288230376151711744, (89699281779 : ℚ) / 1152921504606846976⟩, ⟨(-27025593835 : ℚ) / 576460752303423488, (54051187667 : ℚ) / 1152921504606846976⟩], ![⟨(-798701428703 : ℚ) / 288230376151711744, (1597402857789 : ℚ) / 576460752303423488⟩, ⟨(-324376362513 : ℚ) / 576460752303423488, (324376362509 : ℚ) / 576460752303423488⟩, ⟨(-97552319997 : ℚ) / 288230376151711744, (390209279993 : ℚ) / 1152921504606846976⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state89, box89⟩

end ABCFlow.Leg8Tangent.Q3
