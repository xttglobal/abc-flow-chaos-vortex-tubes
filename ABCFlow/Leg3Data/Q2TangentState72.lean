/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-8474187733 : ℚ) / 576460752303423488, (8474187271 : ℚ) / 576460752303423488⟩, ⟨(-12853551835 : ℚ) / 576460752303423488, (25707103653 : ℚ) / 1152921504606846976⟩, ⟨(-19861318701 : ℚ) / 1152921504606846976, (1241332419 : ℚ) / 72057594037927936⟩], ![⟨(-51149526131 : ℚ) / 288230376151711744, (102299052317 : ℚ) / 576460752303423488⟩, ⟨(-116195335593 : ℚ) / 576460752303423488, (232390671177 : ℚ) / 1152921504606846976⟩, ⟨(-178346220365 : ℚ) / 1152921504606846976, (89173110183 : ℚ) / 576460752303423488⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state72, box72⟩

end ABCFlow.Leg3Tangent.Q2
