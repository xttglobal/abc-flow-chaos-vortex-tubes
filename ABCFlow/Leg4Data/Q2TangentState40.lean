/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-38944519 : ℚ) / 1152921504606846976, (19472263 : ℚ) / 576460752303423488⟩, ⟨(-10550709 : ℚ) / 1152921504606846976, (5275351 : ℚ) / 576460752303423488⟩, ⟨(-5750345 : ℚ) / 1152921504606846976, (5750345 : ℚ) / 1152921504606846976⟩], ![⟨(-1619781739 : ℚ) / 288230376151711744, (1619781743 : ℚ) / 288230376151711744⟩, ⟨(-573771535 : ℚ) / 576460752303423488, (143442883 : ℚ) / 144115188075855872⟩, ⟨(-366909541 : ℚ) / 1152921504606846976, (366909541 : ℚ) / 1152921504606846976⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state40, box40⟩

end ABCFlow.Leg4Tangent.Q2
