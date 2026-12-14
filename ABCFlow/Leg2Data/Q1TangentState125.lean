/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-4107335446169 : ℚ) / 1152921504606846976, (1026833861267 : ℚ) / 288230376151711744⟩, ⟨(-713342449111 : ℚ) / 1152921504606846976, (713342449125 : ℚ) / 1152921504606846976⟩, ⟨(-212427245761 : ℚ) / 1152921504606846976, (53106811443 : ℚ) / 288230376151711744⟩], ![⟨(-7216716094015 : ℚ) / 288230376151711744, (28866864375379 : ℚ) / 1152921504606846976⟩, ⟨(-4915262628263 : ℚ) / 1152921504606846976, (4915262628257 : ℚ) / 1152921504606846976⟩, ⟨(-720242453523 : ℚ) / 576460752303423488, (720242453523 : ℚ) / 576460752303423488⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state125, box125⟩

end ABCFlow.Leg2Tangent.Q1
