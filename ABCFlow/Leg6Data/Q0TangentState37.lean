/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-76084173 : ℚ) / 1152921504606846976, (76084173 : ℚ) / 1152921504606846976⟩, ⟨(-62048733 : ℚ) / 1152921504606846976, (62048731 : ℚ) / 1152921504606846976⟩, ⟨(-39537473 : ℚ) / 1152921504606846976, (19768735 : ℚ) / 576460752303423488⟩], ![⟨(-526016711 : ℚ) / 288230376151711744, (2104066825 : ℚ) / 1152921504606846976⟩, ⟨(-1803934617 : ℚ) / 1152921504606846976, (225491825 : ℚ) / 144115188075855872⟩, ⟨(-1213090225 : ℚ) / 1152921504606846976, (1213090221 : ℚ) / 1152921504606846976⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state37, box37⟩

end ABCFlow.Leg6Tangent.Q0
