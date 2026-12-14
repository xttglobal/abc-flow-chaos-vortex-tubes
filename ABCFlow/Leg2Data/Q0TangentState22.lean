/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-452575 : ℚ) / 576460752303423488, (905157 : ℚ) / 1152921504606846976⟩, ⟨(-733699 : ℚ) / 1152921504606846976, (183423 : ℚ) / 288230376151711744⟩, ⟨(-36093 : ℚ) / 288230376151711744, (36093 : ℚ) / 288230376151711744⟩], ![⟨(-221945677 : ℚ) / 1152921504606846976, (221945681 : ℚ) / 1152921504606846976⟩, ⟨(-180092887 : ℚ) / 1152921504606846976, (22511611 : ℚ) / 144115188075855872⟩, ⟨(-33086507 : ℚ) / 1152921504606846976, (16543253 : ℚ) / 576460752303423488⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state22, box22⟩

end ABCFlow.Leg2Tangent.Q0
