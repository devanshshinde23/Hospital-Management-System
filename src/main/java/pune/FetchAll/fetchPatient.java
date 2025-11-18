package pune.FetchAll;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import pune.Models.Patient;

public class fetchPatient implements RowMapper<Patient>
{

	@Override
	public Patient mapRow(ResultSet rs, int rowNum) throws SQLException {
		Patient p1 = new Patient();
		p1.setName(rs.getString(2));
		p1.setEmail(rs.getString(3));
		p1.setPhone(rs.getString(4));
		p1.setDate(rs.getString(7));
		return p1;
	}

}
