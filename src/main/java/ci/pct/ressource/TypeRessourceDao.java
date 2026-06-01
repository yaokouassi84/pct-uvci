package ci.pct.ressource;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ci.pct.db.DbConnexion;
import ci.pct.donnees.TypeRessource;

public class TypeRessourceDao {
 
 public List<TypeRessource> listerTypes() throws SQLException {
     List<TypeRessource> types = new ArrayList<>();
     String sql = "SELECT * FROM typeressource ORDER BY idTypRess";
     
     try (Connection conn = DbConnexion.getConnection();
          PreparedStatement ps = conn.prepareStatement(sql);
          ResultSet rs = ps.executeQuery()) {
         
         while (rs.next()) {
             TypeRessource type = new TypeRessource();
             type.setIdTypRess(rs.getInt("idTypRess"));
             type.setLibelle(rs.getString("libelle"));
             types.add(type);
         }
     }
     return types;
 }
//Ajouter un nouveau type et retourner son ID
public int ajouterType(TypeRessource type) throws SQLException {
  String sql = "INSERT INTO typeressource (libelle) VALUES (?)";
  
  try (Connection conn = DbConnexion.getConnection();
       PreparedStatement ps = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
      
      ps.setString(1, type.getLibelle());
      ps.executeUpdate();
      
      ResultSet rs = ps.getGeneratedKeys();
      if (rs.next()) {
          return rs.getInt(1);
      }
  }
  return -1;
}
}