package topmodels.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import topmodels.model.*;
import topmodels.repository.*;

import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@RestController
@CrossOrigin(origins = "*", allowedHeaders = "*", methods = {RequestMethod.GET, RequestMethod.POST, RequestMethod.PUT, RequestMethod.DELETE})
@RequestMapping("/api")
public class AutenticacionController {

    @Autowired private UsuarioRepository usuarioRepository;
    @Autowired private EventoRepository eventoRepository;
    @Autowired private DepartamentoRepository departamentoRepository;
    @Autowired private FinanzaRepository finanzaRepository;

    // ==========================================
    // 👑 GESTIÓN DE USUARIOS, ACCESOS Y ROLES
    // ==========================================

    @GetMapping("/usuarios")
    public List<Usuario> obtenerUsuarios() {
        return usuarioRepository.findAll();
    }

    @PostMapping("/usuarios")
    public Usuario guardarUsuario(@RequestBody Usuario usuario) {
        if (usuario.getEstado() == null || usuario.getEstado().isEmpty()) {
            usuario.setEstado(usuario.getIdRol() != null && usuario.getIdRol() != 3 ? "Activo" : "Pendiente");
        }
        if (usuario.getIdRol() == null) {
            usuario.setIdRol(3);
        }
        return usuarioRepository.save(usuario);
    }

    @PutMapping("/usuarios/aprobar/{id}")
    public ResponseEntity<Usuario> aprobarAspirante(@PathVariable Long id) {
        Optional<Usuario> usuarioOpt = usuarioRepository.findById(id);
        if (usuarioOpt.isPresent()) {
            Usuario usuario = usuarioOpt.get();
            usuario.setEstado("Activo");
            usuario.setIdRol(2);
            usuarioRepository.save(usuario);

            finanzaRepository.save(new Finanza("Matrícula de Ingreso Oficial - ID: " + id, 350.0, "Ingreso", LocalDate.now()));
            return ResponseEntity.ok(usuario);
        }
        return ResponseEntity.notFound().build();
    }

    @DeleteMapping("/usuarios/{id}")
    public ResponseEntity<Void> eliminarUsuario(@PathVariable Long id) {
        if (usuarioRepository.existsById(id)) {
            usuarioRepository.deleteById(id);
            return ResponseEntity.ok().build();
        }
        return ResponseEntity.notFound().build();
    }

    @GetMapping("/metricas")
    public Map<String, Object> obtenerMetricas() {
        List<Usuario> todosLosUsuarios = usuarioRepository.findAll();

        long totalModelos = todosLosUsuarios.stream().filter(u -> "Activo".equalsIgnoreCase(u.getEstado()) && u.getIdRol() == 2).count();
        long totalAspirantes = todosLosUsuarios.stream().filter(u -> "Pendiente".equalsIgnoreCase(u.getEstado())).count();
        long totalEventos = eventoRepository.count();

        List<Finanza> todasLasFinanzas = finanzaRepository.findAll();
        double totalIngresos = todasLasFinanzas.stream().filter(f -> "Ingreso".equalsIgnoreCase(f.getTipo())).mapToDouble(Finanza::getMonto).sum();
        double totalEgresos = todasLasFinanzas.stream().filter(f -> "Egreso".equalsIgnoreCase(f.getTipo())).mapToDouble(Finanza::getMonto).sum();

        Map<String, Object> metricas = new HashMap<>();
        metricas.put("status", "success");
        metricas.put("modelosActivas", totalModelos);
        metricas.put("eventosMes", totalEventos);
        metricas.put("aspirantesEvaluar", totalAspirantes);
        metricas.put("balanceCaja", totalIngresos - totalEgresos);
        return metricas;
    }

    // ==========================================
    // 🔐 ENDPOINT DE LOGIN CORREGIDO (ERROR 500 SOLUCIONADO)
    // ==========================================
    @PostMapping("/login")
    public ResponseEntity<?> iniciarSesion(@RequestBody Map<String, String> credenciales) {
        // Capturamos las credenciales usando los nombres exactos que envía tu HTML
        String correoIngresado = credenciales.get("correoUsuario");
        String passwordIngresada = credenciales.get("passwordEncriptada");

        // Validación de seguridad por si llegan nulos
        if (correoIngresado == null || passwordIngresada == null) {
            Map<String, String> respuesta = new HashMap<>();
            respuesta.put("error", "Los campos correoUsuario o passwordEncriptada no fueron recibidos.");
            return ResponseEntity.badRequest().body(respuesta);
        }

        final String correoBuscar = correoIngresado.trim();

        // Buscamos en la base de datos usando tu getter real
        Optional<Usuario> usuarioOpt = usuarioRepository.findAll().stream()
                .filter(u -> u.getCorreoUsuario() != null && correoBuscar.equalsIgnoreCase(u.getCorreoUsuario().trim()))
                .findFirst();

        if (usuarioOpt.isPresent()) {
            Usuario usuario = usuarioOpt.get();

            // Verificación de contraseña en texto plano
            if (!passwordIngresada.equals(usuario.getPasswordEncriptada())) {
                Map<String, String> respuesta = new HashMap<>();
                respuesta.put("error", "Contraseña incorrecta.");
                return ResponseEntity.badRequest().body(respuesta);
            }

            // Si el usuario aún está pendiente de aprobación
            if ("Pendiente".equalsIgnoreCase(usuario.getEstado())) {
                Map<String, String> respuesta = new HashMap<>();
                respuesta.put("error", "Tu cuenta aún está pendiente de aprobación por administración.");
                return ResponseEntity.badRequest().body(respuesta);
            }

            // Login Exitoso
            return ResponseEntity.ok(usuario);
        }

        // Si no encuentra el correo en la base de datos
        Map<String, String> respuesta = new HashMap<>();
        respuesta.put("error", "El correo ingresado no está registrado.");
        return ResponseEntity.badRequest().body(respuesta);
    }

    // ==========================================
    // 📅 GESTIÓN DE EVENTOS
    // ==========================================
    @GetMapping("/eventos")
    public List<Evento> listarEventos() { return eventoRepository.findAll(); }

    @PostMapping("/eventos")
    public Evento crearEvento(@RequestBody Evento evento) {
        if(evento.getEstadoProyecto() == null) evento.setEstadoProyecto("Confirmado");
        return eventoRepository.save(evento);
    }

    @DeleteMapping("/eventos/{id}")
    public ResponseEntity<Void> eliminarEvento(@PathVariable Long id) {
        if (eventoRepository.existsById(id)) { eventoRepository.deleteById(id); return ResponseEntity.ok().build(); }
        return ResponseEntity.notFound().build();
    }

    // ==========================================
    // 🏢 GESTIÓN DE DEPARTAMENTOS
    // ==========================================
    @GetMapping("/departamentos")
    public List<Departamento> listarDepartamentos() { return departamentoRepository.findAll(); }

    @PostMapping("/departamentos")
    public Departamento crearDepartamento(@RequestBody Departamento depto) {
        if (depto.getEncargado() == null || depto.getEncargado().trim().isEmpty()) depto.setEncargado("Sin Asignar");
        if (depto.getSede() == null || depto.getSede().trim().isEmpty()) depto.setSede("Sede Central");
        return departamentoRepository.save(depto);
    }

    @PutMapping("/departamentos/cambiar-estado/{id}")
    public ResponseEntity<Departamento> cambiarEstadoDepto(@PathVariable Long id) {
        Optional<Departamento> deptoOpt = departamentoRepository.findById(id);
        if (deptoOpt.isPresent()) {
            Departamento d = deptoOpt.get();
            d.setEstado("Activo".equals(d.getEstado()) ? "Inactivo" : "Activo");
            return ResponseEntity.ok(departamentoRepository.save(d));
        }
        return ResponseEntity.notFound().build();
    }

    @DeleteMapping("/departamentos/{id}")
    public ResponseEntity<Void> eliminarDepartamento(@PathVariable Long id) {
        if (departamentoRepository.existsById(id)) { departamentoRepository.deleteById(id); return ResponseEntity.ok().build(); }
        return ResponseEntity.notFound().build();
    }

    // ==========================================
    // 📊 REPORTE FINANCIERO
    // ==========================================
    @GetMapping("/finanzas")
    public List<Finanza> listarFinanzas() { return finanzaRepository.findAll(); }

    @PostMapping("/finanzas")
    public Finanza registrarTransaccion(@RequestBody Finanza f) {
        if(f.getFecha() == null) f.setFecha(LocalDate.now());
        return finanzaRepository.save(f);
    }
}