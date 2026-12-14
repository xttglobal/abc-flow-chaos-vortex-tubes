/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-568920713977 : ℚ) / 1152921504606846976, (568920714001 : ℚ) / 1152921504606846976⟩, ⟨(-69016242947 : ℚ) / 1152921504606846976, (17254060737 : ℚ) / 288230376151711744⟩, ⟨(-48219525927 : ℚ) / 1152921504606846976, (48219525931 : ℚ) / 1152921504606846976⟩], ![⟨(-4977304307701 : ℚ) / 1152921504606846976, (622163038145 : ℚ) / 144115188075855872⟩, ⟨(-35678773921 : ℚ) / 72057594037927936, (570860382745 : ℚ) / 1152921504606846976⟩, ⟨(-394667251117 : ℚ) / 1152921504606846976, (394667251107 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state94, box94⟩

end ABCFlow.Leg2Tangent.Q3
