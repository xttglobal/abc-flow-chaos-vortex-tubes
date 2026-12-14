/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-535201726659 : ℚ) / 1152921504606846976, (535201724217 : ℚ) / 1152921504606846976⟩, ⟨(-98754144481 : ℚ) / 288230376151711744, (197508288963 : ℚ) / 576460752303423488⟩, ⟨(-249908982417 : ℚ) / 1152921504606846976, (249908982407 : ℚ) / 1152921504606846976⟩], ![⟨(-4027685061041 : ℚ) / 1152921504606846976, (4027685061191 : ℚ) / 1152921504606846976⟩, ⟨(-2589242062071 : ℚ) / 1152921504606846976, (2589242062045 : ℚ) / 1152921504606846976⟩, ⟨(-773704622565 : ℚ) / 576460752303423488, (386852311287 : ℚ) / 288230376151711744⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state108, box108⟩

end ABCFlow.Leg7Tangent.Q0
