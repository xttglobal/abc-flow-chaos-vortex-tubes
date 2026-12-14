/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-826527945 : ℚ) / 144115188075855872, (1653055923 : ℚ) / 288230376151711744⟩, ⟨(-3480141565 : ℚ) / 1152921504606846976, (1740070783 : ℚ) / 576460752303423488⟩, ⟨(-2027619359 : ℚ) / 576460752303423488, (2027619359 : ℚ) / 576460752303423488⟩], ![⟨(-105732185987 : ℚ) / 576460752303423488, (105732186159 : ℚ) / 576460752303423488⟩, ⟨(-4237789623 : ℚ) / 144115188075855872, (4237789623 : ℚ) / 144115188075855872⟩, ⟨(-9716261259 : ℚ) / 288230376151711744, (38865045035 : ℚ) / 1152921504606846976⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state62, box62⟩

end ABCFlow.Leg4Tangent.Q2
