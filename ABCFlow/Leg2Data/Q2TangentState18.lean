/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-480711 : ℚ) / 1152921504606846976, (240357 : ℚ) / 576460752303423488⟩, ⟨(-376633 : ℚ) / 1152921504606846976, (376637 : ℚ) / 1152921504606846976⟩, ⟨(-100531 : ℚ) / 1152921504606846976, (50265 : ℚ) / 576460752303423488⟩], ![⟨(-120526727 : ℚ) / 1152921504606846976, (120526729 : ℚ) / 1152921504606846976⟩, ⟨(-94477889 : ℚ) / 1152921504606846976, (94477887 : ℚ) / 1152921504606846976⟩, ⟨(-12382563 : ℚ) / 576460752303423488, (24765127 : ℚ) / 1152921504606846976⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state18, box18⟩

end ABCFlow.Leg2Tangent.Q2
