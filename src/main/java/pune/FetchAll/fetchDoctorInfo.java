package pune.FetchAll;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import pune.Models.Doctor;

public class fetchDoctorInfo implements RowMapper<Doctor>{

	@Override
	public Doctor mapRow(ResultSet rs, int rowNum) throws SQLException {
		
		Doctor d1 = new Doctor();
		
		d1.setName(rs.getString(2));
		
		return d1;
	} 

	
}
