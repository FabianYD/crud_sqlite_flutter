class Producto {
  final int? id;
  final String nombre;
  final String descripcion;
  final double precio;

  Producto({
    this.id,
    required this.nombre,
    this.descripcion = '',
    this.precio = 0.0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'descripcion': descripcion,
      'precio': precio,
    };
  }

  factory Producto.fromMap(Map<String, dynamic> map) {
    return Producto(
      id: map['id'] as int?,
      nombre: map['nombre'] as String,
      descripcion: map['descripcion'] as String? ?? '',
      precio: (map['precio'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Producto copyWith({
    int? id,
    String? nombre,
    String? descripcion,
    double? precio,
  }) {
    return Producto(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      descripcion: descripcion ?? this.descripcion,
      precio: precio ?? this.precio,
    );
  }
}
