package topmodels.model;

import jakarta.persistence.*;

@Entity
@Table(name = "departamentos")
public class Departamento {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "nombre", nullable = false)
    private String nombre;

    @Column(name = "encargado")
    private String encargado;

    @Column(name = "sede")
    private String sede;

    @Column(name = "estado")
    private String estado; // "Activo" o "Inactivo"

    public Departamento() {}

    public Departamento(String nombre, String encargado, String sede, String estado) {
        this.nombre = nombre;
        this.encargado = encargado;
        this.sede = sede;
        this.estado = estado;
    }

    // Getters y Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    public String getEncargado() { return encargado; }
    public void setEncargado(String encargado) { this.encargado = encargado; }
    public String getSede() { return sede; }
    public void setSede(String sede) { this.sede = sede; }
    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }
}