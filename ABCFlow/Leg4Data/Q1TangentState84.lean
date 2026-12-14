/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-75273115005 : ℚ) / 576460752303423488, (150546231491 : ℚ) / 1152921504606846976⟩, ⟨(-59753213277 : ℚ) / 1152921504606846976, (29876606641 : ℚ) / 576460752303423488⟩, ⟨(-70955818481 : ℚ) / 1152921504606846976, (4434738655 : ℚ) / 72057594037927936⟩], ![⟨(-1299302077177 : ℚ) / 1152921504606846976, (1299302075307 : ℚ) / 1152921504606846976⟩, ⟨(-244003506249 : ℚ) / 576460752303423488, (488007012493 : ℚ) / 1152921504606846976⟩, ⟨(-289366975313 : ℚ) / 576460752303423488, (72341743829 : ℚ) / 144115188075855872⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state84, box84⟩

end ABCFlow.Leg4Tangent.Q1
