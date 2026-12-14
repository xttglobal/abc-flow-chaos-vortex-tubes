/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-380380176307 : ℚ) / 1152921504606846976, (380380177391 : ℚ) / 1152921504606846976⟩, ⟨(-63886233077 : ℚ) / 1152921504606846976, (31943116545 : ℚ) / 576460752303423488⟩, ⟨(-18696623963 : ℚ) / 576460752303423488, (37393247915 : ℚ) / 1152921504606846976⟩], ![⟨(-891083228697 : ℚ) / 288230376151711744, (891083228001 : ℚ) / 288230376151711744⟩, ⟨(-570098759559 : ℚ) / 1152921504606846976, (570098759577 : ℚ) / 1152921504606846976⟩, ⟨(-332259253239 : ℚ) / 1152921504606846976, (83064813305 : ℚ) / 288230376151711744⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state91, box91⟩

end ABCFlow.Leg3Tangent.Q3
