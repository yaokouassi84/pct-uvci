package ci.pct.donnees;

public class Semestre {
	 
    private Integer idSem;
    private String libelleSemestre;
 
    public Semestre() {}
 
    public Semestre(Integer idSem, String libelleSemestre) {
        this.idSem = idSem;
        this.libelleSemestre = libelleSemestre;
    }
 
    public Integer getIdSem() { return idSem; }
    public void setIdSem(Integer idSem) { this.idSem = idSem; }
 
    public String getLibelleSemestre() { return libelleSemestre; }
    public void setLibelleSemestre(String libelleSemestre) { this.libelleSemestre = libelleSemestre; }
 
    @Override
    public String toString() {
        return "Semestre [idSem=" + idSem + ", libelleSemestre=" + libelleSemestre + "]";
    }
}