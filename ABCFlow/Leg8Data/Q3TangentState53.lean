/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-247184279 : ℚ) / 288230376151711744, (30898041 : ℚ) / 36028797018963968⟩, ⟨(-144135849 : ℚ) / 576460752303423488, (144135853 : ℚ) / 576460752303423488⟩, ⟨(-62206347 : ℚ) / 288230376151711744, (124412693 : ℚ) / 576460752303423488⟩], ![⟨(-3761547057 : ℚ) / 72057594037927936, (60184753221 : ℚ) / 1152921504606846976⟩, ⟨(-3934284035 : ℚ) / 1152921504606846976, (1967142021 : ℚ) / 576460752303423488⟩, ⟨(-2860945109 : ℚ) / 1152921504606846976, (2860945109 : ℚ) / 1152921504606846976⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state53, box53⟩

end ABCFlow.Leg8Tangent.Q3
