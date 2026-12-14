/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-743677153759 : ℚ) / 1152921504606846976, (185919288505 : ℚ) / 288230376151711744⟩, ⟨(-20700552599 : ℚ) / 288230376151711744, (41401105197 : ℚ) / 576460752303423488⟩, ⟨(-31488511409 : ℚ) / 576460752303423488, (15744255705 : ℚ) / 288230376151711744⟩], ![⟨(-3166207691413 : ℚ) / 576460752303423488, (6332415383427 : ℚ) / 1152921504606846976⟩, ⟨(-329383361457 : ℚ) / 576460752303423488, (164691680731 : ℚ) / 288230376151711744⟩, ⟨(-493917300737 : ℚ) / 1152921504606846976, (123479325183 : ℚ) / 288230376151711744⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state97, box97⟩

end ABCFlow.Leg4Tangent.Q2
