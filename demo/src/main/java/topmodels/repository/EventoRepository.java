package topmodels.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import topmodels.model.Evento;

@Repository
public interface EventoRepository extends JpaRepository<Evento, Long> {
}