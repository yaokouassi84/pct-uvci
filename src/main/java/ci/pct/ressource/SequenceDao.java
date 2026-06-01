package ci.pct.ressource;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ci.pct.db.DbConnexion;
import ci.pct.donnees.Sequence;

public class SequenceDao {
 
 public List<Sequence> listerSequences() throws SQLException {
     List<Sequence> sequences = new ArrayList<>();
     String sql = "SELECT * FROM sequence ORDER BY idSeq";
     
     try (Connection conn = DbConnexion.getConnection();
          PreparedStatement ps = conn.prepareStatement(sql);
          ResultSet rs = ps.executeQuery()) {
         
         while (rs.next()) {
             Sequence seq = new Sequence();
             seq.setIdSeq(rs.getInt("idSeq"));
             seq.setTitreSequence(rs.getString("titreSequence"));
             seq.setDescriptionSequence(rs.getString("descriptionSequence"));
             sequences.add(seq);
         }
     }
     return sequences;
 }
//Ajouter une nouvelle séquence et retourner son ID
public int ajouterSequence(Sequence sequence) throws SQLException {
  String sql = "INSERT INTO sequence (titreSequence, descriptionSequence) VALUES (?, ?)";
  
  try (Connection conn = DbConnexion.getConnection();
       PreparedStatement ps = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
      
      ps.setString(1, sequence.getTitreSequence());
      ps.setString(2, sequence.getDescriptionSequence());
      ps.executeUpdate();
      
      ResultSet rs = ps.getGeneratedKeys();
      if (rs.next()) {
          return rs.getInt(1);
      }
  }
  return -1;
}
}