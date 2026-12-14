/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-1091172969331 : ℚ) / 1152921504606846976, (1091172968691 : ℚ) / 1152921504606846976⟩, ⟨(-12775444943 : ℚ) / 18014398509481984, (408814238175 : ℚ) / 576460752303423488⟩, ⟨(-418957500067 : ℚ) / 1152921504606846976, (209478750029 : ℚ) / 576460752303423488⟩], ![⟨(-6779525800949 : ℚ) / 1152921504606846976, (847440725089 : ℚ) / 144115188075855872⟩, ⟨(-4885701608845 : ℚ) / 1152921504606846976, (4885701608847 : ℚ) / 1152921504606846976⟩, ⟨(-614363949197 : ℚ) / 288230376151711744, (1228727898389 : ℚ) / 576460752303423488⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state116, box116⟩

end ABCFlow.Leg8Tangent.Q2
