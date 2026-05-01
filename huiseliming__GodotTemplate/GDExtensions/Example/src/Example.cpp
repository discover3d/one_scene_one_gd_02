#include "Example.h"

#include <godot_cpp/variant/utility_functions.hpp>

namespace GDExtensions
{

void Example::_bind_methods()
{
    godot::ClassDB::bind_method(godot::D_METHOD("print", "what"), &Example::print);
}

void Example::print(const String& what)
{
    godot::UtilityFunctions::print(what);
}

}
