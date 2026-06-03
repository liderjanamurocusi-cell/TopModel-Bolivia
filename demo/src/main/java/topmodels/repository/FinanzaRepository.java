package topmodels.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import topmodels.model.Finanza;

@Repository
public interface FinanzaRepository extends JpaRepository<Finanza, Long> {
}