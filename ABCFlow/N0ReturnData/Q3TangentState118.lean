/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-1594945966411 : ℚ) / 1152921504606846976, (398736491665 : ℚ) / 288230376151711744⟩, ⟨(-248110111221 : ℚ) / 288230376151711744, (248110111221 : ℚ) / 288230376151711744⟩, ⟨(-379583669237 : ℚ) / 1152921504606846976, (379583669231 : ℚ) / 1152921504606846976⟩], ![⟨(-5238177433955 : ℚ) / 576460752303423488, (10476354867135 : ℚ) / 1152921504606846976⟩, ⟨(-6352680367113 : ℚ) / 1152921504606846976, (6352680367105 : ℚ) / 1152921504606846976⟩, ⟨(-2389094199007 : ℚ) / 1152921504606846976, (597273549751 : ℚ) / 288230376151711744⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state118, box118⟩

end ABCFlow.N0ReturnTangent.Q3
