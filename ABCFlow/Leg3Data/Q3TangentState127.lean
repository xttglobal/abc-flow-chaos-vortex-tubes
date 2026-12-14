/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-4593437012037 : ℚ) / 1152921504606846976, (2296718506569 : ℚ) / 576460752303423488⟩, ⟨(-298679689951 : ℚ) / 576460752303423488, (597359379869 : ℚ) / 1152921504606846976⟩, ⟨(-20385845457 : ℚ) / 144115188075855872, (81543381821 : ℚ) / 576460752303423488⟩], ![⟨(-34549179482913 : ℚ) / 1152921504606846976, (34549179480891 : ℚ) / 1152921504606846976⟩, ⟨(-4402220114275 : ℚ) / 1152921504606846976, (4402220114227 : ℚ) / 1152921504606846976⟩, ⟨(-591140369143 : ℚ) / 576460752303423488, (1182280738261 : ℚ) / 1152921504606846976⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state127, box127⟩

end ABCFlow.Leg3Tangent.Q3
