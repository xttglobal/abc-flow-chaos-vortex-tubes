/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-44520889 : ℚ) / 288230376151711744, (44520885 : ℚ) / 288230376151711744⟩, ⟨(-36731413 : ℚ) / 1152921504606846976, (36731411 : ℚ) / 1152921504606846976⟩, ⟨(-14515585 : ℚ) / 576460752303423488, (7257793 : ℚ) / 288230376151711744⟩], ![⟨(-4551952259 : ℚ) / 288230376151711744, (2275976139 : ℚ) / 144115188075855872⟩, ⟨(-736956149 : ℚ) / 576460752303423488, (1473912305 : ℚ) / 1152921504606846976⟩, ⟨(-358661859 : ℚ) / 576460752303423488, (717323717 : ℚ) / 1152921504606846976⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state46, box46⟩

end ABCFlow.N0ReturnTangent.Q0
