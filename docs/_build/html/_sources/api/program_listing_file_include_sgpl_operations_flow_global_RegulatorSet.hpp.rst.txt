
.. _program_listing_file_include_sgpl_operations_flow_global_RegulatorSet.hpp:

Program Listing for File RegulatorSet.hpp
=========================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_operations_flow_global_RegulatorSet.hpp>` (``include/sgpl/operations/flow_global/RegulatorSet.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_OPERATIONS_FLOW_GLOBAL_REGULATORSET_HPP_INCLUDE
   #define SGPL_OPERATIONS_FLOW_GLOBAL_REGULATORSET_HPP_INCLUDE
   
   #include <map>
   #include <set>
   #include <string>
   
   #include "../../../../third-party/conduit/include/uit_emp/tools/hash_namify.hpp"
   #include "../../../../third-party/conduit/include/uit_emp/tools/string_utils.hpp"
   
   #include "../../hardware/Core.hpp"
   #include "../../program/Instruction.hpp"
   #include "../../program/Program.hpp"
   
   namespace sgpl {
   namespace global {
   
   template< size_t JUMP_TABLE_IDX=0 >
   struct RegulatorSet {
   
     template<typename Spec>
     static void run(
       sgpl::Core<Spec>& core,
       const sgpl::Instruction<Spec>& inst,
       const sgpl::Program<Spec>&,
       typename Spec::peripheral_t&
     ) noexcept {
   
       auto& jump_table = core.GetGlobalJumpTable( JUMP_TABLE_IDX );
       for ( const auto uid : jump_table.MatchRaw(inst.tag) ) {
         // (+) values down regulate
         // (-) values up regulate
         jump_table.SetRegulator(
           uid,
           core.registers[ inst.args[0] ]
         );
       }
   
     }
   
     static std::string name() {
       if constexpr ( JUMP_TABLE_IDX == 0 ) {
         return "Set Global Regulator";
       } else if constexpr ( JUMP_TABLE_IDX == 1 ) {
         return "Set Secondary Global Regulator";
       } else return uit_emp::to_string(
         "Set ", JUMP_TABLE_IDX, "iary Global Regulator"
       );
     }
   
     static size_t prevalence() { return 1; }
   
     template<typename Spec>
     static auto descriptors( const sgpl::Instruction<Spec>& inst ) {
   
       using tag_t = typename Spec::tag_t;
   
       return std::map<std::string, std::string>{
         { "argument a", uit_emp::to_string( static_cast<int>( inst.args[0] ) ) },
         { "summary", "set global regulator value to a" },
         { "target jump table", uit_emp::to_string( JUMP_TABLE_IDX ) },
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
         "global regulation",
       };
     }
   
   };
   
   } // namespace global
   } // namespace sgpl
   
   #endif // #ifndef SGPL_OPERATIONS_FLOW_GLOBAL_REGULATORSET_HPP_INCLUDE
