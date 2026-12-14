/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-2705641 : ℚ) / 1152921504606846976, (2705645 : ℚ) / 1152921504606846976⟩, ⟨(-1023699 : ℚ) / 576460752303423488, (511849 : ℚ) / 288230376151711744⟩, ⟨(-426631 : ℚ) / 1152921504606846976, (426631 : ℚ) / 1152921504606846976⟩], ![⟨(-136872141 : ℚ) / 288230376151711744, (547488573 : ℚ) / 1152921504606846976⟩, ⟨(-408024739 : ℚ) / 1152921504606846976, (408024745 : ℚ) / 1152921504606846976⟩, ⟨(-71419387 : ℚ) / 1152921504606846976, (35709693 : ℚ) / 576460752303423488⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state27, box27⟩

end ABCFlow.Leg8Tangent.Q1
