/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-12616570453 : ℚ) / 1152921504606846976, (12616567627 : ℚ) / 1152921504606846976⟩, ⟨(-13273039225 : ℚ) / 1152921504606846976, (829564951 : ℚ) / 72057594037927936⟩, ⟨(-5632076575 : ℚ) / 576460752303423488, (5632076575 : ℚ) / 576460752303423488⟩], ![⟨(-233501557971 : ℚ) / 1152921504606846976, (233501559827 : ℚ) / 1152921504606846976⟩, ⟨(-112700134305 : ℚ) / 1152921504606846976, (112700134305 : ℚ) / 1152921504606846976⟩, ⟨(-95207038213 : ℚ) / 1152921504606846976, (95207038211 : ℚ) / 1152921504606846976⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state67, box67⟩

end ABCFlow.Leg4Tangent.Q3
