package topmodels.model;

import jakarta.persistence.*;

@Entity
@Table(name = "usuarios")
public class Usuario {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "nombre_completo", nullable = false)
    private String nombreCompleto;

    @Column(name = "correo_usuario", nullable = false, unique = true)
    private String correoUsuario;

    @Column(name = "password_encriptada", nullable = false)
    private String passwordEncriptada;

    @Column(name = "id_rol")
    private Integer idRol;

    @Column(name = "estado")
    private String estado;

    // Constructor Vacío Obligatorio para JPA
    public Usuario() {}

    // Constructor completo para crear registros fácilmente
    public Usuario(String nombreCompleto, String correoUsuario, String passwordEncriptada, Integer idRol, String estado) {
        this.nombreCompleto = nombreCompleto;
        this.correoUsuario = correoUsuario;
        this.passwordEncriptada = passwordEncriptada;
        this.idRol = idRol;
        this.estado = estado;
    }

    // Encapsulamiento (Getters y Setters)
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getNombreCompleto() { return nombreCompleto; }
    public void setNombreCompleto(String nombreCompleto) { this.nombreCompleto = nombreCompleto; }

    public String getCorreoUsuario() { return correoUsuario; }
    public void setCorreoUsuario(String correoUsuario) { this.correoUsuario = correoUsuario; }

    public String getPasswordEncriptada() { return passwordEncriptada; }
    public void setPasswordEncriptada(String passwordEncriptada) { this.passwordEncriptada = passwordEncriptada; }

    public Integer getIdRol() { return idRol; }
    public void setIdRol(Integer idRol) { this.idRol = idRol; }

    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }
}