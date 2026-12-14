/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-1094803419613 : ℚ) / 1152921504606846976, (1094803419827 : ℚ) / 1152921504606846976⟩, ⟨(-410058264531 : ℚ) / 576460752303423488, (51257283065 : ℚ) / 72057594037927936⟩, ⟨(-211173229981 : ℚ) / 576460752303423488, (422346459931 : ℚ) / 1152921504606846976⟩], ![⟨(-6813507888849 : ℚ) / 1152921504606846976, (6813507889141 : ℚ) / 1152921504606846976⟩, ⟨(-2454507973579 : ℚ) / 576460752303423488, (1227253986795 : ℚ) / 288230376151711744⟩, ⟨(-620429998777 : ℚ) / 288230376151711744, (310214999391 : ℚ) / 144115188075855872⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state116, box116⟩

end ABCFlow.Leg8Tangent.Q3
