/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-3444729765 : ℚ) / 288230376151711744, (13778916777 : ℚ) / 1152921504606846976⟩, ⟨(-17317272945 : ℚ) / 1152921504606846976, (17317272935 : ℚ) / 1152921504606846976⟩, ⟨(-4043827641 : ℚ) / 288230376151711744, (16175310563 : ℚ) / 1152921504606846976⟩], ![⟨(-54206605273 : ℚ) / 288230376151711744, (108413211295 : ℚ) / 576460752303423488⟩, ⟨(-72293654237 : ℚ) / 576460752303423488, (144587308475 : ℚ) / 1152921504606846976⟩, ⟨(-524476885 : ℚ) / 4503599627370496, (134266082559 : ℚ) / 1152921504606846976⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state69, box69⟩

end ABCFlow.Leg4Tangent.Q3
