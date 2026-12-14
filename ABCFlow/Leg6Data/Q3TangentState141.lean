/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State141
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box141 : Fin 2 → JetChecker.Box := ![![⟨(-345154558949 : ℚ) / 576460752303423488, (345154558539 : ℚ) / 576460752303423488⟩, ⟨(-183071637377 : ℚ) / 1152921504606846976, (183071637375 : ℚ) / 1152921504606846976⟩, ⟨(-211121132123 : ℚ) / 1152921504606846976, (211121132129 : ℚ) / 1152921504606846976⟩], ![⟨(-3844519138441 : ℚ) / 576460752303423488, (3844519138353 : ℚ) / 576460752303423488⟩, ⟨(-635186784827 : ℚ) / 576460752303423488, (635186784815 : ℚ) / 576460752303423488⟩, ⟨(-1329973645861 : ℚ) / 1152921504606846976, (1329973645855 : ℚ) / 1152921504606846976⟩]]

def state141 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state141, box141⟩

end ABCFlow.Leg6Tangent.Q3
