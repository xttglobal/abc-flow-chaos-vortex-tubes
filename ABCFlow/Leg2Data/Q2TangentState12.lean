/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-191725 : ℚ) / 1152921504606846976, (191723 : ℚ) / 1152921504606846976⟩, ⟨(-142291 : ℚ) / 1152921504606846976, (71147 : ℚ) / 576460752303423488⟩, ⟨(-47413 : ℚ) / 576460752303423488, (23707 : ℚ) / 288230376151711744⟩], ![⟨(-48335643 : ℚ) / 1152921504606846976, (12083911 : ℚ) / 288230376151711744⟩, ⟨(-4500007 : ℚ) / 144115188075855872, (36000055 : ℚ) / 1152921504606846976⟩, ⟨(-24062617 : ℚ) / 1152921504606846976, (24062619 : ℚ) / 1152921504606846976⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state12, box12⟩

end ABCFlow.Leg2Tangent.Q2
