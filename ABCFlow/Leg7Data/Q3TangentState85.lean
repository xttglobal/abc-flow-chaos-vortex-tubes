/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-32836377731 : ℚ) / 144115188075855872, (262691021493 : ℚ) / 1152921504606846976⟩, ⟨(-12571212831 : ℚ) / 144115188075855872, (25142425663 : ℚ) / 288230376151711744⟩, ⟨(-44871691071 : ℚ) / 576460752303423488, (89743382137 : ℚ) / 1152921504606846976⟩], ![⟨(-2099571248997 : ℚ) / 1152921504606846976, (2099571250277 : ℚ) / 1152921504606846976⟩, ⟨(-769425713807 : ℚ) / 1152921504606846976, (384712856897 : ℚ) / 576460752303423488⟩, ⟨(-85730631107 : ℚ) / 144115188075855872, (685845048875 : ℚ) / 1152921504606846976⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state85, box85⟩

end ABCFlow.Leg7Tangent.Q3
