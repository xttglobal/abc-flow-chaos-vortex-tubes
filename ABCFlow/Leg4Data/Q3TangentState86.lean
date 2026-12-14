/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-51365463385 : ℚ) / 288230376151711744, (12841365723 : ℚ) / 72057594037927936⟩, ⟨(-36602621433 : ℚ) / 576460752303423488, (73205242867 : ℚ) / 1152921504606846976⟩, ⟨(-16715215081 : ℚ) / 288230376151711744, (66860860319 : ℚ) / 1152921504606846976⟩], ![⟨(-885533568789 : ℚ) / 576460752303423488, (1771067138845 : ℚ) / 1152921504606846976⟩, ⟨(-299569193435 : ℚ) / 576460752303423488, (599138386873 : ℚ) / 1152921504606846976⟩, ⟨(-546695117061 : ℚ) / 1152921504606846976, (546695117055 : ℚ) / 1152921504606846976⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state86, box86⟩

end ABCFlow.Leg4Tangent.Q3
