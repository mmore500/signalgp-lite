
.. _program_listing_file_include_sgpl_operations_flow_local_RegulatorDecay.hpp:

Program Listing for File RegulatorDecay.hpp
===========================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_operations_flow_local_RegulatorDecay.hpp>` (``include/sgpl/operations/flow_local/RegulatorDecay.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_OPERATIONS_FLOW_LOCAL_REGULATORDECAY_HPP_INCLUDE
   #define SGPL_OPERATIONS_FLOW_LOCAL_REGULATORDECAY_HPP_INCLUDE
   
   #include <map>
   #include <set>
   #include <string>
   
   #include "../../../../third-party/conduit/include/uit_emp/tools/hash_namify.hpp"
   #include "../../../../third-party/conduit/include/uit_emp/tools/string_utils.hpp"
   #include "../../../../third-party/conduit/include/uitsl/algorithm/clamp_cast.hpp"
   
   #include "../../hardware/Core.hpp"
   #include "../../program/Instruction.hpp"
   #include "../../program/Program.hpp"
   
   namespace sgpl {
   namespace local {
   
   struct RegulatorDecay {
   
     template<typename Spec>
     static void run(
       sgpl::Core<Spec>& core,
       const sgpl::Instruction<Spec>& inst,
       const sgpl::Program<Spec>&,
       typename Spec::peripheral_t&
     ) noexcept {
   
       for ( const auto uid : core.GetLocalJumpTable().MatchRaw(inst.tag) ) {
         core.GetLocalJumpTable().DecayRegulator(
           uid,
           uitsl::clamp_cast<int32_t>( core.registers[ inst.args[0] ] )
         );
       }
   
     }
   
     static std::string name() { return "Decay Local Regulator"; }
   
     static size_t prevalence() { return 1; }
   
     template<typename Spec>
     static auto descriptors( const sgpl::Instruction<Spec>& inst ) {
   
       using tag_t = typename Spec::tag_t;
   
       return std::map<std::string, std::string>{
         { "argument a", uit_emp::to_string( static_cast<int>( inst.args[0] ) ) },
         { "summary", "decay local regulator value by register a" },
         { "tag bits", uit_emp::to_string( inst.tag ) },
         { "tag moniker", uit_emp::hash_namify( std::hash< tag_t >{}( inst.tag ) ) },
       };
     }
   
     template<typename Spec>
     static std::set<std::string> categories(const sgpl::Instruction<Spec>&) {
       return {
         "intrinsic",
         "op",
         "regulation",
         "local regulation",
       };
     }
   
   };
   
   } // namespace local
   } // namespace sgpl
   
   #endif // #ifndef SGPL_OPERATIONS_FLOW_LOCAL_REGULATORDECAY_HPP_INCLUDE
