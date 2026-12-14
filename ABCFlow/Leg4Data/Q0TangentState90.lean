/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-353230451631 : ℚ) / 1152921504606846976, (176615224923 : ℚ) / 576460752303423488⟩, ⟨(-10010347327 : ℚ) / 144115188075855872, (10010347325 : ℚ) / 144115188075855872⟩, ⟨(-50986194909 : ℚ) / 1152921504606846976, (50986194919 : ℚ) / 1152921504606846976⟩], ![⟨(-3018864801565 : ℚ) / 1152921504606846976, (3018864800661 : ℚ) / 1152921504606846976⟩, ⟨(-651580157253 : ℚ) / 1152921504606846976, (651580157291 : ℚ) / 1152921504606846976⟩, ⟨(-103560954955 : ℚ) / 288230376151711744, (207121909895 : ℚ) / 576460752303423488⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state90, box90⟩

end ABCFlow.Leg4Tangent.Q0
