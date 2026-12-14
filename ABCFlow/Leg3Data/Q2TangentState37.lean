/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-10630997 : ℚ) / 576460752303423488, (21261923 : ℚ) / 1152921504606846976⟩, ⟨(-7492899 : ℚ) / 1152921504606846976, (7492875 : ℚ) / 1152921504606846976⟩, ⟨(-1614217 : ℚ) / 576460752303423488, (3228435 : ℚ) / 1152921504606846976⟩], ![⟨(-1896134493 : ℚ) / 576460752303423488, (1896134499 : ℚ) / 576460752303423488⟩, ⟨(-257756357 : ℚ) / 288230376151711744, (257756355 : ℚ) / 288230376151711744⟩, ⟨(-137270693 : ℚ) / 576460752303423488, (68635347 : ℚ) / 288230376151711744⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state37, box37⟩

end ABCFlow.Leg3Tangent.Q2
