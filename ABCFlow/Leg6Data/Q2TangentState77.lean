/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-1343190493 : ℚ) / 576460752303423488, (2686380937 : ℚ) / 1152921504606846976⟩, ⟨(-288407133 : ℚ) / 288230376151711744, (144203567 : ℚ) / 144115188075855872⟩, ⟨(-524333909 : ℚ) / 576460752303423488, (524333901 : ℚ) / 576460752303423488⟩], ![⟨(-7515117931 : ℚ) / 144115188075855872, (60120943445 : ℚ) / 1152921504606846976⟩, ⟨(-18389229861 : ℚ) / 1152921504606846976, (18389229859 : ℚ) / 1152921504606846976⟩, ⟨(-16736511297 : ℚ) / 1152921504606846976, (16736511287 : ℚ) / 1152921504606846976⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state77, box77⟩

end ABCFlow.Leg6Tangent.Q2
