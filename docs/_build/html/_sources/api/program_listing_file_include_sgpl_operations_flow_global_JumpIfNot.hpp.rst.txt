
.. _program_listing_file_include_sgpl_operations_flow_global_JumpIfNot.hpp:

Program Listing for File JumpIfNot.hpp
======================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_operations_flow_global_JumpIfNot.hpp>` (``include/sgpl/operations/flow_global/JumpIfNot.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_OPERATIONS_FLOW_GLOBAL_JUMPIFNOT_HPP_INCLUDE
   #define SGPL_OPERATIONS_FLOW_GLOBAL_JUMPIFNOT_HPP_INCLUDE
   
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
   
   struct JumpIfNot {
   
     template<typename Spec>
     static void run(
       sgpl::Core<Spec>& core,
       const sgpl::Instruction<Spec>& inst,
       const sgpl::Program<Spec>&,
       typename Spec::peripheral_t&
     ) noexcept {
       if ( !core.registers[ inst.args[0] ] ) {
         core.JumpToGlobalAnchorMatch( inst.tag );
         if ( !core.registers[ inst.args[1] ] ) core.ResetRegisters();
       }
     }
   
     static std::string name() { return "Global Jump If Not"; }
   
     static size_t prevalence() { return 1; }
   
     template<typename Spec>
     static auto descriptors( const sgpl::Instruction<Spec>& inst ) {
   
       using tag_t = typename Spec::tag_t;
   
       return std::map<std::string, std::string>{
         { "argument a", uit_emp::to_string( static_cast<int>( inst.args[0] ) ) },
         { "argument b", uit_emp::to_string( static_cast<int>( inst.args[1] ) ) },
         { "summary", "if !a, goto global anchor; if !b, clear registers" },
         { "tag bits", uit_emp::to_string( inst.tag ) },
         {"tag moniker", uit_emp::hash_namify( std::hash< tag_t >{}( inst.tag ) )},
       };
     }
   
     template<typename Spec>
     static std::set<std::string> categories(const sgpl::Instruction<Spec>&) {
       return {
         "flow",
         "global flow",
         "intrinsic",
         "op",
       };
     }
   
   };
   
   } // namespace global
   } // namespace sgpl
   
   #endif // #ifndef SGPL_OPERATIONS_FLOW_GLOBAL_JUMPIFNOT_HPP_INCLUDE
