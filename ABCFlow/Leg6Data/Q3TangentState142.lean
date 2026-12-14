/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State142
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box142 : Fin 2 → JetChecker.Box := ![![⟨(-810560941657 : ℚ) / 1152921504606846976, (810560940723 : ℚ) / 1152921504606846976⟩, ⟨(-210495046321 : ℚ) / 1152921504606846976, (210495046319 : ℚ) / 1152921504606846976⟩, ⟨(-106455087039 : ℚ) / 576460752303423488, (53227543521 : ℚ) / 288230376151711744⟩], ![⟨(-4457418172793 : ℚ) / 576460752303423488, (4457418172693 : ℚ) / 576460752303423488⟩, ⟨(-718176428587 : ℚ) / 576460752303423488, (718176428575 : ℚ) / 576460752303423488⟩, ⟨(-670588314199 : ℚ) / 576460752303423488, (167647078549 : ℚ) / 144115188075855872⟩]]

def state142 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state142, box142⟩

end ABCFlow.Leg6Tangent.Q3
