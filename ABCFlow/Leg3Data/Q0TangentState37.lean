/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-5314041 : ℚ) / 288230376151711744, (21256147 : ℚ) / 1152921504606846976⟩, ⟨(-7477685 : ℚ) / 1152921504606846976, (934709 : ℚ) / 144115188075855872⟩, ⟨(-806217 : ℚ) / 288230376151711744, (806217 : ℚ) / 288230376151711744⟩], ![⟨(-3790529231 : ℚ) / 1152921504606846976, (3790529297 : ℚ) / 1152921504606846976⟩, ⟨(-32127525 : ℚ) / 36028797018963968, (1028080819 : ℚ) / 1152921504606846976⟩, ⟨(-273830717 : ℚ) / 1152921504606846976, (136915359 : ℚ) / 576460752303423488⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state37, box37⟩

end ABCFlow.Leg3Tangent.Q0
