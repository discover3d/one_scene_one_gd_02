#pragma once 

#include <godot_cpp/classes/node2d.hpp>


namespace GDExtensions
{
using namespace godot;

class Example : public Node2D
{
	GDCLASS(Example, Node2D)


protected:
	// Required entry point that the API calls to bind our class to Godot.
	static void _bind_methods();

public:
	Example() { }
	~Example() { }

	virtual void print(const String& what);

};

}



















