
.. _program_listing_file_include_sgpl_operations_unary_RandomBool.hpp:

Program Listing for File RandomBool.hpp
=======================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_operations_unary_RandomBool.hpp>` (``include/sgpl/operations/unary/RandomBool.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_OPERATIONS_UNARY_RANDOMBOOL_HPP_INCLUDE
   #define SGPL_OPERATIONS_UNARY_RANDOMBOOL_HPP_INCLUDE
   
   #include <map>
   #include <set>
   #include <string>
   
   #include "../../../../third-party/conduit/include/uit_emp/tools/string_utils.hpp"
   
   #include "../../hardware/Core.hpp"
   #include "../../program/Instruction.hpp"
   #include "../../program/Program.hpp"
   #include "../../utility/ThreadLocalRandom.hpp"
   
   namespace sgpl {
   
   class RandomBool {
   
     template<typename Spec>
     static double map_to_unit( const typename Spec::tag_t& tag ) noexcept {
   
       constexpr double max_double = Spec::tag_t::MaxDouble();
   
       return tag.GetDouble() / max_double;
   
     }
   
   public:
   
     template<typename Spec>
     static void run(
       sgpl::Core<Spec>& core,
       const sgpl::Instruction<Spec>& inst,
       const sgpl::Program<Spec>&,
       typename Spec::peripheral_t&
     ) noexcept {
   
       const double p = map_to_unit<Spec>( inst.tag );
   
       core.registers[ inst.args[0] ] = sgpl::tlrand.Get().P( p );
   
     }
   
     static std::string name() { return "Generate Random Bool"; }
   
     static size_t prevalence() { return 1; }
   
     template<typename Spec>
     static auto descriptors( const sgpl::Instruction<Spec>& inst ) {
   
       return std::map<std::string, std::string>{
         { "argument a", uit_emp::to_string( static_cast<int>( inst.args[0] ) ) },
         { "probability", uit_emp::to_string( map_to_unit<Spec>( inst.tag ) ) },
         { "summary", "if p, a = 1; else a = 0" },
       };
     }
   
     template<typename Spec>
     static std::set<std::string> categories(const sgpl::Instruction<Spec>&) {
       return {
         "calculation",
         "intrinsic",
         "op",
         "stochastic",
       };
     }
   
   };
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_OPERATIONS_UNARY_RANDOMBOOL_HPP_INCLUDE
