/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-521664403135 : ℚ) / 1152921504606846976, (65208050007 : ℚ) / 144115188075855872⟩, ⟨(-109994154543 : ℚ) / 1152921504606846976, (109994154541 : ℚ) / 1152921504606846976⟩, ⟨(-8050005655 : ℚ) / 144115188075855872, (32200022619 : ℚ) / 576460752303423488⟩], ![⟨(-4131765166061 : ℚ) / 1152921504606846976, (516470645781 : ℚ) / 144115188075855872⟩, ⟨(-836225387235 : ℚ) / 1152921504606846976, (418112693609 : ℚ) / 576460752303423488⟩, ⟨(-122148575561 : ℚ) / 288230376151711744, (488594302255 : ℚ) / 1152921504606846976⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state90, box90⟩

end ABCFlow.Leg7Tangent.Q0
