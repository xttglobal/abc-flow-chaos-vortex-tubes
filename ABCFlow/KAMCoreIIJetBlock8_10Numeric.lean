/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetBlock8_10Endpoints
import ABCFlow.KAMCoreIIJetBlock8_10Recurrences
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
namespace ABCFlow.KAMCoreIIJetStep8
open ScaledJetChecker KAMCoreIIPrecise

theorem certificate_valid : certificate.Valid := by
  refine ⟨tangent8_0_valid,tangent8_1_valid,h00_valid,h01_valid,h11_valid,
    k000_valid,k001_valid,k011_valid,k111_valid,?_⟩
  intro j
  exact ⟨h00_included j,h01_included j,h11_included j,k000_included j,
    k001_included j,k011_included j,k111_included j⟩
end ABCFlow.KAMCoreIIJetStep8

namespace ABCFlow.KAMCoreIIJetStep9
open ScaledJetChecker KAMCoreIIPrecise

theorem certificate_valid : certificate.Valid := by
  refine ⟨tangent9_0_valid,tangent9_1_valid,h00_valid,h01_valid,h11_valid,
    k000_valid,k001_valid,k011_valid,k111_valid,?_⟩
  intro j
  exact ⟨h00_included j,h01_included j,h11_included j,k000_included j,
    k001_included j,k011_included j,k111_included j⟩
end ABCFlow.KAMCoreIIJetStep9

namespace ABCFlow.KAMCoreIIJetStep10
open ScaledJetChecker KAMCoreIIPrecise

theorem certificate_valid : certificate.Valid := by
  refine ⟨tangent10_0_valid,tangent10_1_valid,h00_valid,h01_valid,h11_valid,
    k000_valid,k001_valid,k011_valid,k111_valid,?_⟩
  intro j
  exact ⟨h00_included j,h01_included j,h11_included j,k000_included j,
    k001_included j,k011_included j,k111_included j⟩
end ABCFlow.KAMCoreIIJetStep10
