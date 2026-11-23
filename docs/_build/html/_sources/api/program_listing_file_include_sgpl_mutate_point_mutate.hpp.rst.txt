
.. _program_listing_file_include_sgpl_mutate_point_mutate.hpp:

Program Listing for File point_mutate.hpp
=========================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_mutate_point_mutate.hpp>` (``include/sgpl/mutate/point_mutate.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_MUTATE_POINT_MUTATE_HPP_INCLUDE
   #define SGPL_MUTATE_POINT_MUTATE_HPP_INCLUDE
   
   #include "../program/Program.hpp"
   
   namespace sgpl {
   
   template<typename Config, typename Spec>
   size_t point_mutate(
     sgpl::Program<Spec> & program,
     const Config& cfg
   ) {
     return program.ApplyPointMutations(
       cfg.SGPL_POINTMUTATE_BITFLIP_RATE()
     );
   }
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_MUTATE_POINT_MUTATE_HPP_INCLUDE
