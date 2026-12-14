/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-210894833091 : ℚ) / 576460752303423488, (52723708275 : ℚ) / 144115188075855872⟩, ⟨(-69915404501 : ℚ) / 1152921504606846976, (17478851125 : ℚ) / 288230376151711744⟩, ⟨(-40856196669 : ℚ) / 1152921504606846976, (40856196671 : ℚ) / 1152921504606846976⟩], ![⟨(-3698723892329 : ℚ) / 1152921504606846976, (1849361945203 : ℚ) / 576460752303423488⟩, ⟨(-73091368753 : ℚ) / 144115188075855872, (292365475017 : ℚ) / 576460752303423488⟩, ⟨(-85052199071 : ℚ) / 288230376151711744, (340208796277 : ℚ) / 1152921504606846976⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state91, box91⟩

end ABCFlow.Leg2Tangent.Q3
