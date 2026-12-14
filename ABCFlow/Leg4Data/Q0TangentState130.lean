/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State130
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box130 : Fin 2 → JetChecker.Box := ![![⟨(-2949435965223 : ℚ) / 576460752303423488, (1474717982039 : ℚ) / 288230376151711744⟩, ⟨(-188082636011 : ℚ) / 288230376151711744, (188082636019 : ℚ) / 288230376151711744⟩, ⟨(-104761649919 : ℚ) / 576460752303423488, (209523299853 : ℚ) / 1152921504606846976⟩], ![⟨(-20012867529565 : ℚ) / 576460752303423488, (40025735058323 : ℚ) / 1152921504606846976⟩, ⟨(-1247548626513 : ℚ) / 288230376151711744, (4990194506007 : ℚ) / 1152921504606846976⟩, ⟨(-21330264549 : ℚ) / 18014398509481984, (341284232777 : ℚ) / 288230376151711744⟩]]

def state130 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state130, box130⟩

end ABCFlow.Leg4Tangent.Q0
