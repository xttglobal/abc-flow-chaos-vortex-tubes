/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-204008537237 : ℚ) / 576460752303423488, (408017073359 : ℚ) / 1152921504606846976⟩, ⟨(-163367094371 : ℚ) / 576460752303423488, (163367094377 : ℚ) / 576460752303423488⟩, ⟨(-62449774811 : ℚ) / 288230376151711744, (249799099239 : ℚ) / 1152921504606846976⟩], ![⟨(-362112115969 : ℚ) / 144115188075855872, (724224231837 : ℚ) / 288230376151711744⟩, ⟨(-507457847197 : ℚ) / 288230376151711744, (1014915694401 : ℚ) / 576460752303423488⟩, ⟨(-1469152307725 : ℚ) / 1152921504606846976, (734576153859 : ℚ) / 576460752303423488⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state108, box108⟩

end ABCFlow.Leg8Tangent.Q2
