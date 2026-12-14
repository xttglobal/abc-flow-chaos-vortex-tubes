/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-66370076461 : ℚ) / 576460752303423488, (132740152705 : ℚ) / 1152921504606846976⟩, ⟨(-29819380801 : ℚ) / 576460752303423488, (59638761603 : ℚ) / 1152921504606846976⟩, ⟨(-91266988319 : ℚ) / 1152921504606846976, (91266988313 : ℚ) / 1152921504606846976⟩], ![⟨(-1071599706489 : ℚ) / 1152921504606846976, (267899926819 : ℚ) / 288230376151711744⟩, ⟨(-114318360999 : ℚ) / 288230376151711744, (457273443995 : ℚ) / 1152921504606846976⟩, ⟨(-87263501611 : ℚ) / 144115188075855872, (174527003227 : ℚ) / 288230376151711744⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state81, box81⟩

end ABCFlow.Leg7Tangent.Q3
