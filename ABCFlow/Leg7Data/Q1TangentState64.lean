/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-13233116925 : ℚ) / 1152921504606846976, (13233111751 : ℚ) / 1152921504606846976⟩, ⟨(-9469349159 : ℚ) / 1152921504606846976, (1183668643 : ℚ) / 144115188075855872⟩, ⟨(-5030273465 : ℚ) / 576460752303423488, (10060546929 : ℚ) / 1152921504606846976⟩], ![⟨(-267445470915 : ℚ) / 1152921504606846976, (133722735725 : ℚ) / 576460752303423488⟩, ⟨(-79106720059 : ℚ) / 1152921504606846976, (39553360031 : ℚ) / 576460752303423488⟩, ⟨(-10405860735 : ℚ) / 144115188075855872, (83246885883 : ℚ) / 1152921504606846976⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state64, box64⟩

end ABCFlow.Leg7Tangent.Q1
