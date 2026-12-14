/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-18624727 : ℚ) / 288230376151711744, (37249459 : ℚ) / 576460752303423488⟩, ⟨(-16485803 : ℚ) / 1152921504606846976, (16485797 : ℚ) / 1152921504606846976⟩, ⟨(-5543971 : ℚ) / 576460752303423488, (5543971 : ℚ) / 576460752303423488⟩], ![⟨(-678340583 : ℚ) / 72057594037927936, (1356681169 : ℚ) / 144115188075855872⟩, ⟨(-626489931 : ℚ) / 576460752303423488, (78311241 : ℚ) / 72057594037927936⟩, ⟨(-121964779 : ℚ) / 288230376151711744, (487859115 : ℚ) / 1152921504606846976⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state43, box43⟩

end ABCFlow.Leg4Tangent.Q2
