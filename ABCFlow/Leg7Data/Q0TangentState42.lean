/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-79078089 : ℚ) / 1152921504606846976, (79077897 : ℚ) / 1152921504606846976⟩, ⟨(-20637465 : ℚ) / 1152921504606846976, (10318715 : ℚ) / 576460752303423488⟩, ⟨(-12249641 : ℚ) / 1152921504606846976, (1531205 : ℚ) / 144115188075855872⟩], ![⟨(-9677407027 : ℚ) / 1152921504606846976, (2419351759 : ℚ) / 288230376151711744⟩, ⟨(-1545961475 : ℚ) / 1152921504606846976, (772980739 : ℚ) / 576460752303423488⟩, ⟨(-552904643 : ℚ) / 1152921504606846976, (552904643 : ℚ) / 1152921504606846976⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state42, box42⟩

end ABCFlow.Leg7Tangent.Q0
