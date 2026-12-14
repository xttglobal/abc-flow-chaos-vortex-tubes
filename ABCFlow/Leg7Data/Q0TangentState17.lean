/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-116349 : ℚ) / 288230376151711744, (465405 : ℚ) / 1152921504606846976⟩, ⟨(-172361 : ℚ) / 576460752303423488, (344711 : ℚ) / 1152921504606846976⟩, ⟨(-106309 : ℚ) / 1152921504606846976, (106307 : ℚ) / 1152921504606846976⟩], ![⟨(-105868635 : ℚ) / 1152921504606846976, (26467157 : ℚ) / 288230376151711744⟩, ⟨(-78472339 : ℚ) / 1152921504606846976, (78472343 : ℚ) / 1152921504606846976⟩, ⟨(-24021799 : ℚ) / 1152921504606846976, (3002725 : ℚ) / 144115188075855872⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state17, box17⟩

end ABCFlow.Leg7Tangent.Q0
