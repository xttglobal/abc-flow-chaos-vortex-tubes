/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-369884756873 : ℚ) / 576460752303423488, (739769519557 : ℚ) / 1152921504606846976⟩, ⟨(-41170436597 : ℚ) / 576460752303423488, (82340873199 : ℚ) / 1152921504606846976⟩, ⟨(-31325037591 : ℚ) / 576460752303423488, (62650075185 : ℚ) / 1152921504606846976⟩], ![⟨(-1572832779559 : ℚ) / 288230376151711744, (6291331110895 : ℚ) / 1152921504606846976⟩, ⟨(-163508697649 : ℚ) / 288230376151711744, (10219293603 : ℚ) / 18014398509481984⟩, ⟨(-490529475731 : ℚ) / 1152921504606846976, (245264737867 : ℚ) / 576460752303423488⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state97, box97⟩

end ABCFlow.Leg4Tangent.Q1
