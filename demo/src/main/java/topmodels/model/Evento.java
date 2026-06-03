package topmodels.model;

import jakarta.persistence.*;

@Entity
@Table(name = "eventos")
public class Evento {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "nombre_cliente", nullable = false)
    private String nombreCliente;

    @Column(name = "lugar", nullable = false)
    private String lugar;

    @Column(name = "modelos_requeridas")
    private String modelosRequeridas;

    @Column(name = "presupuesto")
    private Double presupuesto;

    @Column(name = "estado_proyecto")
    private String estadoProyecto; // "En Planeación", "Confirmado", "Finalizado"

    public Evento() {}

    public Evento(String nombreCliente, String lugar, String modelosRequeridas, Double presupuesto, String estadoProyecto) {
        this.nombreCliente = nombreCliente;
        this.lugar = lugar;
        this.modelosRequeridas = modelosRequeridas;
        this.presupuesto = presupuesto;
        this.estadoProyecto = estadoProyecto;
    }

    // Getters y Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getNombreCliente() { return nombreCliente; }
    public void setNombreCliente(String nombreCliente) { this.nombreCliente = nombreCliente; }
    public String getLugar() { return lugar; }
    public void setLugar(String lugar) { this.lugar = lugar; }
    public String getModelosRequeridas() { return modelosRequeridas; }
    public void setModelosRequeridas(String modelosRequeridas) { this.modelosRequeridas = modelosRequeridas; }
    public Double getPresupuesto() { return presupuesto; }
    public void setPresupuesto(Double presupuesto) { this.presupuesto = presupuesto; }
    public String getEstadoProyecto() { return estadoProyecto; }
    public void setEstadoProyecto(String estadoProyecto) { this.estadoProyecto = estadoProyecto; }
}