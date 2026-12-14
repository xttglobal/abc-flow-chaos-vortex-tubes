/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-307034816907 : ℚ) / 1152921504606846976, (153517408805 : ℚ) / 576460752303423488⟩, ⟨(-377496782941 : ℚ) / 1152921504606846976, (377496782951 : ℚ) / 1152921504606846976⟩, ⟨(-311230191809 : ℚ) / 1152921504606846976, (311230191825 : ℚ) / 1152921504606846976⟩], ![⟨(-2549013931769 : ℚ) / 1152921504606846976, (1274506966249 : ℚ) / 576460752303423488⟩, ⟨(-2830231502167 : ℚ) / 1152921504606846976, (707557875541 : ℚ) / 288230376151711744⟩, ⟨(-2258512064119 : ℚ) / 1152921504606846976, (2258512064125 : ℚ) / 1152921504606846976⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state112, box112⟩

end ABCFlow.Leg3Tangent.Q1
