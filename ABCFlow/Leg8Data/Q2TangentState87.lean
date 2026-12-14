/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-80668190709 : ℚ) / 288230376151711744, (40334095199 : ℚ) / 144115188075855872⟩, ⟨(-44538736757 : ℚ) / 576460752303423488, (89077473519 : ℚ) / 1152921504606846976⟩, ⟨(-59832989323 : ℚ) / 1152921504606846976, (59832989317 : ℚ) / 1152921504606846976⟩], ![⟨(-38074609659 : ℚ) / 18014398509481984, (2436775017725 : ℚ) / 1152921504606846976⟩, ⟨(-161049356465 : ℚ) / 288230376151711744, (322098712935 : ℚ) / 576460752303423488⟩, ⟨(-108069566167 : ℚ) / 288230376151711744, (216139132329 : ℚ) / 576460752303423488⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state87, box87⟩

end ABCFlow.Leg8Tangent.Q2
