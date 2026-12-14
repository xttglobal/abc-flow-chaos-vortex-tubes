/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-296571913 : ℚ) / 1152921504606846976, (148286227 : ℚ) / 576460752303423488⟩, ⟨(-62772833 : ℚ) / 1152921504606846976, (7846607 : ℚ) / 144115188075855872⟩, ⟨(-51444441 : ℚ) / 1152921504606846976, (6430555 : ℚ) / 144115188075855872⟩], ![⟨(-13532307301 : ℚ) / 576460752303423488, (27064615163 : ℚ) / 1152921504606846976⟩, ⟨(-1043355041 : ℚ) / 576460752303423488, (521677525 : ℚ) / 288230376151711744⟩, ⟨(-1111370537 : ℚ) / 1152921504606846976, (555685269 : ℚ) / 576460752303423488⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state48, box48⟩

end ABCFlow.Leg7Tangent.Q2
