/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-17609792003 : ℚ) / 288230376151711744, (70439167607 : ℚ) / 1152921504606846976⟩, ⟨(-33962391501 : ℚ) / 1152921504606846976, (8490597873 : ℚ) / 288230376151711744⟩, ⟨(-26288123215 : ℚ) / 576460752303423488, (52576246437 : ℚ) / 1152921504606846976⟩], ![⟨(-157990217381 : ℚ) / 288230376151711744, (631960869237 : ℚ) / 1152921504606846976⟩, ⟨(-142846968349 : ℚ) / 576460752303423488, (285693936689 : ℚ) / 1152921504606846976⟩, ⟨(-440906625149 : ℚ) / 1152921504606846976, (110226656289 : ℚ) / 288230376151711744⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state79, box79⟩

end ABCFlow.Leg2Tangent.Q1
