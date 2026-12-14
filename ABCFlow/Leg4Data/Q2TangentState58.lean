/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-2574879999 : ℚ) / 1152921504606846976, (2574880095 : ℚ) / 1152921504606846976⟩, ⟨(-1104593799 : ℚ) / 1152921504606846976, (552296899 : ℚ) / 576460752303423488⟩, ⟨(-230951291 : ℚ) / 288230376151711744, (230951291 : ℚ) / 288230376151711744⟩], ![⟨(-132192908669 : ℚ) / 1152921504606846976, (66096454459 : ℚ) / 576460752303423488⟩, ⟨(-6244715657 : ℚ) / 576460752303423488, (780589457 : ℚ) / 72057594037927936⟩, ⟨(-5011203799 : ℚ) / 576460752303423488, (10022407597 : ℚ) / 1152921504606846976⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state58, box58⟩

end ABCFlow.Leg4Tangent.Q2
