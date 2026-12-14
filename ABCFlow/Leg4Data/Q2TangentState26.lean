/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-841853 : ℚ) / 576460752303423488, (420927 : ℚ) / 288230376151711744⟩, ⟨(-1304633 : ℚ) / 1152921504606846976, (652315 : ℚ) / 576460752303423488⟩, ⟨(-65117 : ℚ) / 288230376151711744, (260467 : ℚ) / 1152921504606846976⟩], ![⟨(-226025685 : ℚ) / 576460752303423488, (452051375 : ℚ) / 1152921504606846976⟩, ⟨(-86805497 : ℚ) / 288230376151711744, (347221985 : ℚ) / 1152921504606846976⟩, ⟨(-60028963 : ℚ) / 1152921504606846976, (30014481 : ℚ) / 576460752303423488⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state26, box26⟩

end ABCFlow.Leg4Tangent.Q2
